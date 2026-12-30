#requires -Version 5.1

<#
.SYNOPSIS
Runs the local runtime and launcher checks without packaging or launching the game.
.DESCRIPTION
Runtime and Full check v0.7.2 cache compatibility after the CLI build. Source
checks always run. Use the release DXC for the 182-file shader comparison.
GIN_TONIC_SHADER_REPLACE_DIR selects a staged package instead of the default paths.
.PARAMETER Scope
Runtime runs the core library and CLI tests. Launcher builds the UI and tests
the Tauri workspace. Full (the default) runs both.
.PARAMETER Hosted
For GitHub's machines. Leaves out the tests that need a D3D12 device, and the
shader byte comparison, because their DXC is not the release one. Packaging
still checks those bytes. Runs the raw reflection tests one at a time, as
the software adapter there crashes when several of them share it.
.EXAMPLE
.\scripts\check.ps1 -Scope Runtime
.EXAMPLE
.\scripts\check.ps1 -Scope Launcher
#>
[CmdletBinding()]
param(
    [ValidateSet('Runtime', 'Launcher', 'Full')]
    [string]$Scope = 'Full',
    [switch]$Hosted
)

$ErrorActionPreference = 'Stop'

function Invoke-Check([string]$Program, [string[]]$Arguments) {
    Write-Host "[$PWD] $Program $($Arguments -join ' ')"
    # Windows PowerShell treats redirected native progress on stderr as errors.
    # Clear the previous status so a process that fails to start cannot pass.
    $ErrorActionPreference = 'Continue'
    $global:LASTEXITCODE = $null
    & $Program @Arguments
    if ($null -eq $global:LASTEXITCODE) { throw "Could not run $Program." }
    if ($global:LASTEXITCODE -ne 0) {
        throw "$Program $($Arguments -join ' ') failed with exit code $global:LASTEXITCODE."
    }
}

$repo = (Get-Item -LiteralPath (Join-Path $PSScriptRoot '..')).FullName
$cargo = (Get-Command cargo -CommandType Application | Select-Object -First 1).Source
Push-Location -LiteralPath $repo
try {
    if ($Scope -ne 'Launcher') {
        $skip = @(if ($Hosted) {
            '--'
            foreach ($test in @(
                'resource::idle::tests::opt_out_skips_stamps'
                'resource::idle::tests::default_on_lowers_across_calm_and_pressure_windows_and_raises_on_next_draw'
                'resource::idle::tests::tight_budget_sweep_uses_pressure_window'
                'resource::placed_unmap_tests::last_anchor_detaches_views_and_tick_reaps_after_copy_release'
                'rr::tests::gather_clears_stale_gap_even_when_rr_is_off'
                'rrraw::distance::tests::rrraw_distance_accepts_interleaved_notes_for_both_consuming_frames'
                'rrraw::distance::tests::rrraw_distance_can_record_before_the_boot_producer'
                'rrraw::distance::tests::rrraw_distance_fill_rejects_bad_normals_and_maps_sky'
                'rrraw::distance::tests::rrraw_distance_future_draw_cannot_impersonate_the_current_clock'
                'rrraw::distance::tests::rrraw_distance_gpu_readback_is_fenced_and_tags_the_token'
                'rrraw::distance::tests::rrraw_distance_gpu_stamp_rejects_stale_frame_and_wrong_jitter'
                'rrraw::guides::specular_motion::tests::rrraw_camera_motion_reprojects_reflector_and_keeps_rough_primary_motion'
            )) { '--skip'; $test }
        })
        Invoke-Check $cargo (@(
            'test', '--locked', '--lib',
            '-p', 'larp-core', '-p', 'larp-loader', '-p', 'larp-pipeline', '-p', 'larp-formats',
            '-p', 'larp-deflate', '-p', 'larp-opus',
            '-p', 'larp-gpu', '-p', 'larp-shader', '-p', 'larp-hle', '-p', 'larp-game', '-p', 'larp-ultrawide'
        ) + $skip + @(if ($Hosted) { '--skip'; 'rrraw::' }))
        if ($Hosted) {
            Invoke-Check $cargo (@('test', '--locked', '--lib', '-p', 'larp-gpu') + $skip + @('--test-threads=1', 'rrraw::'))
        }
        Invoke-Check $cargo @('test', '--locked', '-p', 'larp')

        # The CLI build normally populates target/shader-replace. Skip only
        # absent outputs, never a partial tree or an explicit package path.
        $compat = @('test', '--locked', '-p', 'larp-gpu', '--test', 'v072_cache_compat')
        if ($Hosted) {
            Invoke-Check $cargo ($compat + @('--', '--skip', 'shipped_replacements'))
        } elseif ($env:GIN_TONIC_SHADER_REPLACE_DIR -or (Test-Path -LiteralPath 'target\shader-replace')) {
            Invoke-Check $cargo $compat
        } else {
            Write-Host 'No target/shader-replace directory. Skipping build tree hashes.'
            Invoke-Check $cargo ($compat + @('--', '--skip', 'shipped_replacements'))
        }

        # Packages exclude retired shaders, so check the staged tree strictly.
        $staged = Join-Path $repo 'dist\gin-tonic-america-win64\shader-replace'
        if (-not $env:GIN_TONIC_SHADER_REPLACE_DIR -and (Test-Path -LiteralPath $staged)) {
            try {
                $env:GIN_TONIC_SHADER_REPLACE_DIR = $staged
                Invoke-Check $cargo ($compat + @('--', '--exact', 'shipped_replacements'))
            } finally {
                $env:GIN_TONIC_SHADER_REPLACE_DIR = $null
            }
        }
    }

    if ($Scope -ne 'Runtime') {
        Set-Location -LiteralPath (Join-Path $repo 'launcher')
        $pnpm = Get-Command pnpm -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        $prefix = @()
        if (-not $pnpm) {
            $pnpm = Get-Command corepack -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
            if (-not $pnpm) { throw 'Launcher checks require pnpm or Corepack on PATH.' }
            $prefix = @('pnpm')
        }

        # Corepack shims can otherwise add packageManager to package.json.
        $autoPin = $env:COREPACK_ENABLE_AUTO_PIN
        try {
            $env:COREPACK_ENABLE_AUTO_PIN = '0'
            Invoke-Check $pnpm.Source ($prefix + @('install', '--frozen-lockfile'))
            Invoke-Check $pnpm.Source ($prefix + @('run', 'test'))
            # Tauri embeds this output. Reject a skipped build even on a warm checkout.
            $index = Join-Path $PWD 'dist\index.html'
            $previous = [IO.File]::GetLastWriteTimeUtc($index)
            Invoke-Check $pnpm.Source ($prefix + @('run', 'build'))
            $built = Get-Item -LiteralPath $index
            if ($built.PSIsContainer -or $built.Length -eq 0 -or $built.LastWriteTimeUtc -eq $previous) {
                throw "The frontend build did not regenerate $index."
            }
        } finally {
            $env:COREPACK_ENABLE_AUTO_PIN = $autoPin
        }

        Set-Location -LiteralPath (Join-Path $repo 'launcher\src-tauri')
        Invoke-Check $cargo @('test', '--locked')
    }
} finally {
    Pop-Location
}
Write-Host "$Scope checks passed."
