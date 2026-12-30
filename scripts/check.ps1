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
For GitHub's machines. Leaves out the tests that need a D3D12 device (or the
hardware host, which a machine without a graphics card never makes), and the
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
                'rrraw::energy::tests::rrraw_energy_blends_toward_unit_factor'
                'rrraw::guides::glass::tests::rrraw_glass_attenuates_room_albedo_at_two_roughnesses'
                'rrraw::guides::glass::tests::rrraw_glass_preserves_room_albedo_without_a_pane'
                'rrraw::guides::glass::tests::rrraw_glass_roughness_reads_five_bits_above_the_low_x_normal'
                'rrraw::guides::glass::tests::rrraw_glass_without_reflector_matches_all_four_guides'
                'rrraw::guides::surfaces::tests::a_clear_that_was_never_sent_leaves_no_older_frame_behind_a_skipped_copy'
                'rrraw::guides::surfaces::tests::a_list_the_title_called_for_first_is_ahead_whichever_is_translated_first'
                'rrraw::guides::surfaces::tests::a_surface_counts_only_from_a_list_that_is_sent_ahead_of_the_evaluate'
                'rrraw::guides::surfaces::tests::rrraw_an_evaluate_recorded_early_reads_the_frame_before_and_no_older'
                'rrraw::guides::surfaces::tests::rrraw_only_a_lone_spark_forgets_the_frames_before_and_the_picture_is_clean'
                'rrraw::guides::surfaces::tests::rrraw_snapshots_outlive_the_title_surface_and_are_empty_behind_a_skipped_program'
                'rrraw::guides::surfaces::tests::rrraw_surfaces_layers_bracket_only_the_title_texture_left_in_unordered_access'
                'rrraw::guides::surfaces::tests::rrraw_surfaces_layers_drop_a_bad_layer_and_mismatched_owners_without_failing'
                'rrraw::guides::surfaces::tests::what_was_written_through_an_alias_is_no_surface'
                'rrraw::guides::tests::rrraw_record_chain_layers_water_then_glass_and_keeps_other_pixels'
                'rrraw::guides::tests::rrraw_record_chain_refuses_each_late_plan_before_recording'
                'rrraw::guides::water::tests::rrraw_water_roughness_masks_six_bits_and_adds_the_card_bias_at_0x264'
                'rrraw::hit::tests::rrraw_finish_reports_serial_when_the_list_drops_after_signal_hooks'
                'rrraw::hit::tests::rrraw_present_prunes_routes_past_eight_frames'
                'rrraw::indirect::tests::a_compute_trace_of_the_cards_own_count_is_neither_copied_nor_stamped'
                'rrraw::indirect::tests::a_slot_is_one_dispatchs_until_its_list_has_run_or_was_thrown_away'
                'rrraw::indirect::tests::rrraw_indirect_counts_a_dispatch_only_with_groups_in_all_three_dimensions'
                'rrraw::indirect::tests::rrraw_indirect_predicate_skips_zero_gpu_counts_and_reports_nonzero'
                'rrraw::state::tests::own_layer_outputs_record_water_and_alpha_successes'
                'rrraw::tests::a_copy_behind_a_count_of_zero_leaves_its_target_and_is_not_counted'
                'rrraw::tests::a_layout_comes_from_the_list_and_its_program_never_from_another_list'
                'rrraw::tests::a_texture_read_through_bindings_that_disagree_needs_a_barrier_of_the_list'
                'rrraw::tests::an_input_is_the_first_subresource_and_nothing_that_was_written_through_an_alias'
                'rrraw::tests::rrraw_gpu_water_bias_uses_a_dedicated_snapshot'
                'rrraw::tests::rrraw_resolve_output_takes_what_the_program_writes_and_refuses_views_and_counters'
                'texevents::arena_tests::failed_arena_creation_rechecks_space_and_permission_once'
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
