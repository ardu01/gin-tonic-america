<div align="center">

<img src=".github/assets/christmas.png" width="840" alt="Merry Christmas. GIN TONIC AMERICA is free: a Christmas gift for everyone.">

# GIN TONIC AMERICA

**Our Christmas gift to everyone: free, open source, no sign-up.**

<a href="https://github.com/ardu01/gin-tonic-america/releases/latest/download/gin-tonic-america-win64.zip"><img src=".github/assets/download.svg" width="420" alt="Download for Windows"></a>

[Website](https://ardu01.github.io/gin-tonic-america/) · [All versions](https://github.com/ardu01/gin-tonic-america/releases) · [Guide](docs/gin-tonic-guide.md) · [Requirements](#requirements)

</div>

1. **Download** the ZIP with the button above.
2. **Extract** it into a new folder. Do not start it from inside the ZIP.
3. **Open** `gin-tonic-america-launcher.exe` and choose the folder of your own copy of the title.

Windows may warn about an unknown publisher, because the programs are not signed. No game files are included.

GIN TONIC AMERICA is a modified version of an open-source project that has shut down, and of the version that continued it. See [Modified version](#modified-version). This is **1.1.4**. It is aimed mainly at graphics cards with 12 GB of video memory: lower and honest memory use, fewer freezes and a correct picture. It also takes in all or part of 74 open pull requests for the original, and 243 made for the version that continued it.

> [!IMPORTANT]
> **Tested on one PC only**, with an RTX 4070 SUPER. Other graphics cards, Linux and most settings were checked by automated tests and by reading the code only. Back up your saves before you try it, and see [Good to know](#good-to-know).

**[Guide to settings, HDR, mods and Linux](docs/gin-tonic-guide.md)**

## Benchmark

Measured with [VIrage](https://github.com/VIrage-bench/VIrage) 0.7.3, which flies the same fixed routes on every PC. You can run it too: **System → Benchmark** in the launcher, with **VIrage Reference**, three repeats, a warm-up run and the uncapped frame rate.

RTX 4070 SUPER (12 GB, driver 621.47), Ryzen 9 7900X3D, 32 GB RAM, Windows 11. GIN TONIC AMERICA 1.0.0 at 2560×1440, Series X, DLSS Quality, **Neural Rendering on**, Reflex and Frame Warp on. Frame generation and the frame rate limit are off, so these are rendered frames only.

| Route | Average FPS | 1% low |
| --- | ---: | ---: |
| Island Road | 47.2 | 37.9 |
| Downtown | 43.6 | 33.6 |
| Atlantic Coast | 40.6 | 31.6 |
| Port Road | 43.9 | 36.9 |
| House | 43.6 | 32.0 |
| Fast Drive (220 km/h) | 39.6 | 27.9 |
| **Whole track** | **42.2** | **29.8** |

Each figure is the median of three runs after a warm-up. The three averages for the whole track were 42.3, 42.2 and 42.0 FPS. The 1% low is 1000 divided by the mean of the slowest 1% of frame times in milliseconds. In 22 minutes of measured flight, 26 frames took longer than 50 ms and 2 longer than 100 ms, most of them in Fast Drive. This is one PC. It is not a comparison with the original.

## What is different from the original

Each line says where the change comes from. **This fork** marks the work done in the continued version, before the program took its present name. A number names the pull request for the original project. "Adapted" means that we took only a part of it or changed it to fit.

### New in 1.1.4

- **Stable and Beta in the launcher:** choose which releases it offers, and go back to an earlier one. By `@Sinkleberg`.
- **The benchmark measures the renderer you play with**, also Native. By `@Ibn_razzi`.
- **A Multiplayer page** for FasterMP, a mod by other authors: install it, choose your name and a server, and press **Play online**.
- **Mouse cursor on the weapon wheel**, as on the map and the menus. Idea from PengVIn by `@joshdude`.
- **Native is the new default renderer**, and **Normal** is now called **Legacy**. New installations with a GeForce RTX or Radeon RX 9000 card start on Native. If you already play, the launcher asks you once. HDR, Ray Reconstruction, FSR, XeSS, Neural Rendering, mods, ultrawide and the full F10 menu work in Native now. In our 4K city flight it reached 39 FPS with NVIDIA Reflex off; Legacy had 37 with Reflex on. Native needs about 0.4 GB more video memory, so Legacy can be better with 8 GB. On some NVIDIA cards Native still stops after 20 to 50 minutes, and water or glass can look wrong. **Settings → Graphics → Renderer** takes you back to Legacy.
- **Path tracing**, experimental and off by default: **Settings → Graphics → Experimental**. NVIDIA RTX only, heavy, and only in the Legacy renderer. By `@noasden`.
- **The game starts again** if the launcher still remembers the shader folder of a deleted installation.
- **New players start on Series X** with the Quality preset. The other presets now say what they remove.
- **PortWatch test**, a preset for reports to PortWatch, and **shorter logs** without your user name.

### New in 1.1.3

- **A crash about 12 seconds after the start** is fixed.
- **The native renderer** shows its shader preparation, keeps the picture's shape on wide screens and no longer crashes in F10. It is closed on Radeon cards for now.
- **Clearer advice** when Windows runs out of memory and after the NVIDIA crash with DLSS frame generation.

### New in 1.1.2

- **Native renderer**, experimental and off by default: **Settings → Graphics → Experimental → Renderer**. As fast as the normal one in our test flights, steadier on the open road, with up to 0.4 GB more video memory. It needs Windows 11 24H2, lacks several features and crashes on some cards.
- **NVIDIA with DLSS frame generation:** the launcher warns about the 621 drivers, which crash far more often in our reports than 617.42.
- **Clearer crash messages**, and **Resizable BAR** as a setting.

### New in 1.1.2 Beta 3

- **AMD:** video memory no longer fills up within a minute, as in Beta 1 and 2.
- **NVIDIA with DLSS frame generation:** a switch against our most reported crash. It did not help, so 1.1.2 turns it off again.
- **Graphics presets** leave frame generation as you set it.

### New in 1.1.2 Beta 2

- **More FPS when the processor is the limit**, with the same picture: 69.6 instead of 64.8 FPS on 6 cores. The compiler now learns from recorded play which code matters most.
- **Better advice** when the processor is the limit, in the game and in the launcher.
- **Crash reports** name the place of crashes that said nothing before.

### New in 1.1.2 Beta 1

- **Mod packages for VISE** show up in the launcher, each with a switch.
- **AMD:** a fix that should make crashes with `0x887A0006` rarer, and Anti-Lag 2 in the F10 menu. Both need testers.
- **Max Quality**, a new preset for high-end cards.
- **MFG-Unlocker 1.8.1**. The launcher swaps the old file by itself.

### New in 1.1.1

- **A fix that should make crashes with NVIDIA frame generation rarer.** The crash reports of 1.1.0 showed the driver crashing in games with DLSS frame generation on, on 25 PCs. We could not make it happen ourselves, so players have to confirm it.
- **Crash reports keep the lines that matter**: where the game crashed, and what it was doing when it froze.

### New in 1.1.0

- **Nearly full graphics cards stay fast.** Windows could move about 174 MB that every frame needs to the PC's slower memory. With that data there, the same flight ran at 47 instead of 61 FPS. While the card has room, nothing changes. After **Baphomet**'s work on [Darner](https://git.gtahub.st/TrustNo1/Darner/pulls/1180).
- **The launcher recommends the Performance preset for cards of up to 8 GB.** In a flight through the city it gave 18% more FPS and used 0.4 GB less video memory.
- **67 pull requests by the community**: a crash with explosions, ghosting raw reflections, trigger vibration, late textures on processors with a few slow cores, and many small savings.
- **Cars no longer smear at the rear bumper and shadow with FSR frame generation**, by c0ldpiston (upstream #1604).
- **60 FPS is the default limit**, first person can be limited to vehicles, and the benchmark explains why a run failed.
- **The launcher can send crash reports, if you agree.** It asks once and sends nothing without a yes. [What a report contains](docs/gin-tonic-guide.md#crash-reports).

The [changelog](CHANGELOG.md) names every change and its author.

### The launcher

- New look. The launcher opens on a **Play** page with an evening bay, the current graphics setup, display, shader state and expected video memory. The other pages share its colours and rounded controls, and short lists of choices show every option at once. (this fork)
- All pages are one long page. You scroll from **Play** through **Settings**, **Saves** and **Mods** to **System** without a stop, and the menu shows where you are. **Settings → Launcher → One long page** switches back to separate pages. (this fork)
- All six themes have their own version of the sky. **Sunset** replaces the orange theme and is the default. (this fork)
- New name and icon. The programs are `gin-tonic-america.exe` and `gin-tonic-america-launcher.exe`.
- Links to the original's website, chat and donation page are gone. (this fork)
- The panels in the game match the launcher: the performance panel (**F9**), the settings (**F10**) and the messages at the top of the picture. (this fork)
- **Settings → Game → Quit Game in the pause menu** adds that entry to the game's own menu. It is off by default. When you turn it on, the launcher asks and then downloads two add-ons by other authors from their own pages: NativeQuit 0.4.4 and the mod loader VISE 0.9.10. They are not part of this package. VISE is set up so that frame generation keeps working. Windows only. (this fork)
- **The Multiplayer page** sets up [FasterMP](https://git.gtahub.st/FasterMP/FasterMP) (GPL-3.0), a multiplayer mod by other authors. The game loads it only when you start with **Play online**, never with another button. When you install it, the launcher asks and then downloads its two files from [fastermp.app](https://fastermp.app). It installs them only if FasterMP's authors signed them. Choose your name and a server there, then press **Play online**. In the game, **F8** opens FasterMP's own window. Servers see your internet address, as in any online game. FasterMP's usage counts stay off in games you start from this launcher. For help with servers or the mod itself, ask its authors. Windows only.
- **System → Benchmark** works again. It uses the official release of [VIrage](https://github.com/VIrage-bench/VIrage), because the copy that the original offered is gone. (this fork)

### Video memory and PC memory

- 12 GB cards now let render targets share video memory, which the original does only on smaller cards. (this fork)
- Cards under 14 GB reserve general and geometry memory in smaller blocks, and 12 GB cards do the same for textures, so less of it sits unused. (this fork)
- With shared memory, a texture or buffer that the game has let go now stays until the graphics card is done with it. This is a safeguard found while reading issue 287. It is not proven to fix any reported crash. (this fork)
- Textures kept for later are trimmed down to the real limit. The old count stopped too early and kept too much video memory. (#38)
- A card close to its memory limit no longer retries the same few textures when it tidies up, so the others get their turn. (#34)
- Memory held for copies back to the PC is freed when the copy is done, not when its command list happens to be used again. (#165)
- Resting command lists no longer hold on to upload buffers. (#63)
- Upload memory that nobody uses is given back even while the game is busy, and sooner when the PC is short of memory. (#48)
- When the PC is short of memory, streaming blocks that a late read was still using are freed too. (#41)
- With less than 6 GB of RAM free, empty parts of the game's memory leave RAM first. That was about 180 MB in one session, and more with a mod that reads all of the game's memory. Nothing is thrown away, and with enough free RAM nothing changes. (this fork)
- Two memory blocks for copies between the PC and the card start at 32 MB instead of 128 MB each. (this fork)
- Looking for changed data in a memory page needs less temporary memory. (#47)
- Ray tracing work memory that was just freed under pressure no longer fills up again with old buffers. (#44)

### Freezes and loading

- All shaders that one frame needs now share a single second of waiting. Before, a frame could wait for several slow ones in turn. A few essential shaders keep their own limits. (this fork)
- The game no longer slows down for as long as one very slow shader takes to build. It stops waiting for it after a second and leaves it to the background. (this fork)
- **Prepare Shaders** reads only the game files that hold shaders. It went through about 44 GB of other files before. (this fork)
- The first start after an update is as fast as any other, if the update does not touch the code that prepares shaders. Every update made the game go through all its shaders again. Each start checks a few hundred of them. (this fork)
- A finished shader reaches the picture at once and is saved to disk afterwards. It could wait up to five seconds for a busy disk queue. (#53)
- When a frame needs several textures, those that can be finished right away come first, and only then does it wait for the rest. (#220)
- Tidying up texture memory blocks the loading threads for a shorter time. (#39)
- The queue that prepares textures drops finished entries, so it no longer refuses new work while it is full of old ones. (#52)
- Texture reads that are finished or cancelled no longer count as loading work. (#245)
- A thread that waits for upload memory wakes as soon as enough is free, and not up to two seconds later. (#37)
- Small reads that slip past a large one no longer push other loading queues back. (#55, adapted)
- Loading threads reuse their work buffers instead of making new ones of several megabytes. (#72)
- Changing an audio, vibration or controller variable no longer throws away the list that makes the next start fast. (#204)

### Picture

- Headlights should leave fewer bright speckles on roads. The original corrected one road shader. This fork corrects 41 more with the same fault. A few road shaders are built differently and are not covered. (this fork)
- Busy scenes have more room for the views each draw needs. When that room ran out, objects were missing until older work finished. (this fork)
- Some shader data is now read from the copy made for its own frame. It could already belong to the next one. (#262)
- Some geometry data near the start of a memory block was read as zeros and is now read correctly. (#259)
- After a list of draw commands is split, buffers are refreshed before they are used again, so no old data shows. (#90, adapted, only the case after a split)
- The step that picks the lit windows of distant buildings is no longer skipped when its shader is late. This is related to the reports about window lights, but not proven to fix them. (#189)
- With raw reflections, two threads can no longer set up the same reflection shader at the same moment. No picture fault is known to come from this. (#234)

### Crashes and stability

- On some PCs the game ended on its title screen because of one missing check. That exact case is now answered and the game goes on. (#206)
- When Windows has no memory left for another thread, sound keeps working and the game still writes its queued saves as it closes. This covers some refused threads, not all of them. (#127)
- Large game files with a damaged copy in the Windows file cache are read again from the drive, up to 16 MB instead of 4 MB. (#138)
- A background task that is queued just as its queue closes still runs. (#125)
- An internal error in the input code no longer leaves the game's controls locked. (#190)

### DLSS, frame generation and Neural Rendering

- After a pause for memory, Neural Rendering returns only when its model fits too. It used to come back too early, pause again within a second, and repeat that with a hitch each time. (this fork)
- Neural Rendering accepts its file on FAT32 and exFAT drives and through short folder names. If the check fails, the log says at which step. (#253)
- DLSS frame generation pauses while the game is minimized and comes back reliably. Going on while minimized is the likely, but unproven, cause of a reported crash. (#179)
- Frame generation frees extra copies of its input that no frame has used for a while. (#21)
- Frame generation now waits for async compute work that may still be drawing the picture. (#280, adapted, only this ordering)

### Controls

- Nitro can have a second key on keyboard, besides holding the horn key: **F10 → Key bindings → Nitro**, or the launcher. No key is set at first. (this fork)
- With **Keyboard and mouse** off, the button choices for cars, boats, aircraft and drones now apply on a controller. The game did not know which seat you were in. (this fork)
- With **Keyboard and mouse** off, `VehicleAutoCenter = off` is respected too. (#223)
- The right stick works again after the mouse was moved on the weapon wheel and similar screens. (#188, adapted)
- The mouse steers the weapon and radio wheel also with `NativeAim = 0`. (#185)
- On the pause map, **Space** and **Shift** act where the mouse points and no longer jump to the middle. (#251)
- Switching weapons with the mouse wheel is set up only once the game's controls are ready. If that happened too early, the wheel could stay wrong for the whole session. (#248)
- Chinese, Japanese and Korean input methods no longer open over the game. (#112)
- One unreadable line in `bindings.ini` no longer blocks every change made in F10. The line becomes a comment. (#201)

### Launcher and overlay

- The launcher no longer installs the original's releases, because those would replace the changes made here. Its own search for updates is switched off in this version.
- The estimate of video memory learns from your last run, if that run used more than expected. It never goes down because of it. (this fork)
- If your last run with the same settings ran short of memory, the launcher shows a tight fit. (this fork)
- With **Ultrawide** on and **Resolution** on **Auto**, the estimate uses the size set in `uw-options.ini` and not the whole display. (this fork)
- Words such as `yes`, `no`, `true` and `false` now mean the same in all the shared on/off environment variables. (this fork)
- The launcher and the performance overlay show the fork's version. (this fork)
- The performance panel (**F9**) can also sit at the top center or bottom center. (#283, adapted)
- Its position and the overlay opacity can be set in the launcher under **Settings → Display → Overlays**. (#181)
- A frame rate limit of 25 FPS is offered in F10 and the launcher. (#162)
- The first processor figure after you reopen the full panel is correct, and the busiest thread is no longer mixed up with an older one. (#193, adapted)
- The launcher and F10 now say that async compute only works with 5 rendering threads. On most PCs more are used, so the switch did nothing. (#116, adapted), (#167)
- If the launcher's page cannot start, it tries once more with a separate browser profile. (#241)
- The error box at startup opens in front of other windows. (#230)
- `gin-tonic-america.exe` has the GIN TONIC AMERICA icon. (#256)
- 28 error messages were translated to Simplified Chinese, and about a dozen others to all launcher languages. (#257), (#203, adapted)
- On Linux laptops, the launcher waits long enough for a sleeping NVIDIA card to answer. (#237)

### For troubleshooting

These changes explain a problem better. They do not repair it.

- System checks and crash cards mention processor and memory errors that Windows has logged. Only their number is read. (#240)
- Crash cards now name heap corruption and a full thread stack. (#202, adapted)
- Faults inside Windows' own D3D12 file get a card of their own, without advice that does not apply. (#207, adapted)
- If a native mod was involved in a crash, the card names mods as a possible cause and says how to test without them. (#211)
- If the game ended because the graphics card did not answer for 20 seconds or more, the card says so. (#169)
- Any damaged `.rpf` file is recognised, not only `packs.rpf`. (#212, adapted)
- If Windows lost the drive while playing, the launcher says that and no longer blames the game files. (#229)
- `LARP_COMPUTE_RUN` can now be tried on NVIDIA cards under Windows against graphics card hangs. It is off unless you set it, and not proven to help. (#249)
- The warning about slow shader building names the driver calls that are running. (#243)
- The log says when `LARP_DEFER_LISTS` has switched deferred lists off. (#143)
- Graphics card crash reports also name the work before the point where the card stopped. (#141)
- Reports about waiting for the graphics card leave room for the work that matters. (#210)
- The log shows both limits for shader building while you play. (#213, adapted)
- `LARP_LOG_HITCH_DETAIL` accepts more ways to say "on", and the log says at the start whether it is on. (#208, adapted)
- Detailed hitch reports split the time spent on streamed textures into five steps. (#221, adapted)
- Hitch reports give three different waits their own names. (#43)
- The optional trace of submissions no longer subtracts work that was done earlier on another thread. (#42)

### Developers and packaging

- Release programs no longer contain the folder names of the PC that built them, and the release script refuses a package that does. (this fork)
- The package holds the licence texts of libopus and libdeflate. (this fork)
- A workflow for GitHub Actions can build and publish releases by hand. It skips four tests that need a graphics card and leaves the comparison of shader bytes to packaging. (this fork)
- Source files keep fixed line endings, so builds from different PCs can use the same shader cache. (this fork)
- The shader table and its tests match this fork's road fix. (this fork)
- Code, launcher styles and shader sources that nothing used are gone. (this fork)
- The code graph used for development covers fewer folders. (this fork)
- Dead GitHub links in the documents lead to working copies. (#216, adapted)
- The Linux link in the issue form works again. (#114, adapted, only this link)
- PS5 Pro can be chosen in bug reports. (#219)
- The run record accepts the same upscaler and colour filter values as the game. (#215)
- In input scripts, a new press of a button is no longer ended by the release of an earlier one. (#115)
- The list of regression tests points to the right file again. (#117)

## Good to know

Watch for these while you play:

- **The first start can take longer.** Coming from the original or from an early version of this fork, the list of prepared shaders is made again, and coming from the original the changed road shaders too. Keep your shader cache.
- **Objects may appear a moment late.** That is the price of shorter freezes. An object that stays missing is worth a report.
- **One wait has no limit.** The first time the shader for distant window lights is built, the game waits until it is ready.
- **Flickering, wrong colours or textures that load again** can point to the memory changes. Sharing can be switched off, see below.
- **Neural Rendering may stay paused for longer** when video memory is short.
- **Only DLSS frame generation pauses while minimized.** FSR and XeSS are unchanged.
- **A drifting right stick** that rests past about 25% keeps the mouse off the weapon wheel and similar screens.
- **Playing with a controller only, and Reflex 2 Frame Warp on:** it now uses its gentler profile in vehicles, because the seat is known. Frame Warp is off by default.
- **After saving keys in F10**, look for a new comment in `bindings.ini`. It marks a line that could not be read.
- **The title screen fix leaves no line in the log** when it steps in.

What you can switch off or on:

| Setting | Effect |
| --- | --- |
| `LARP_ALIAS_SHARE=0` | Render targets no longer share video memory. Uses more of it. |
| `LARP_TRIM_EMPTY_PAGES=0` | Empty game memory stays in RAM even when RAM is short. |
| `LARP_KIND_LOOKUP_GUARD=0` | Turns off the title screen fix. |
| `LARP_COMPUTE_RUN=8` | Adds a wait after every 8 compute steps, or any number you choose. NVIDIA under Windows. May cost speed. Remove it to turn it off. |
| `LARP_LOG_HITCH_DETAIL=1` | More detail about long frames in the log. |
| `LARP_LOG_THREAD_CPU=1` | Logs the busiest threads while the full performance panel is open. |
| **Neural Rendering**, **Frame generation**, **Async compute** | Can be turned off in the launcher's settings. |

The names in capitals are environment variables. Close the launcher, set the variable and start the launcher from the same PowerShell window:

```powershell
$env:LARP_ALIAS_SHARE = '0'
.\gin-tonic-america-launcher.exe
```

The other changes have no switch. To go back, restore the copy of your folder.

This fork's builds do not use the performance profile that the original's builds use, so they may run slightly slower.

## Install

[Download `gin-tonic-america-win64.zip`](https://github.com/ardu01/gin-tonic-america/releases/latest/download/gin-tonic-america-win64.zip), extract it into a new folder and start `gin-tonic-america-launcher.exe`. The [quick start in the guide](docs/gin-tonic-guide.md#quick-start) has the details. To check the download, compare it with `SHA256SUMS.txt` from the [same release](https://github.com/ardu01/gin-tonic-america/releases/latest). To replace an older GIN TONIC AMERICA folder:

1. Close the game and the launcher.
2. Copy your GIN TONIC AMERICA folder, your saves and your launcher settings to a safe place. **Settings → Launcher → Folders** shows where your saves are. The launcher settings are in `launcher-config.json`, in `%APPDATA%\app.gin-tonic.america` or beside the launcher.
3. Extract `gin-tonic-america-win64.zip` over your GIN TONIC AMERICA folder and replace the files. Your runtimes and mods stay in place.
4. Start `gin-tonic-america-launcher.exe` from that folder. It should show **v1.1.4**.

**Coming from the original or from an earlier version of this fork, install this one by hand once.** The older launchers look at another address and do not show this version.

This version does not look for updates by itself. Later versions appear on the [releases page](https://github.com/ardu01/gin-tonic-america/releases) and are installed with the steps above.

Installing a release of the original by hand replaces this fork's changes.

**Portable:** to keep the launcher's settings next to the program, create an empty file named `gin-tonic-portable.txt` beside `gin-tonic-america-launcher.exe` before the first start. Settings and saves that already exist elsewhere stay where they are.

### Linux (experimental)

One player reports that 1.0.2 works well on Bazzite with an RTX 4070 Ti and GE-Proton, apart from rare crashes. We only tested the launcher ourselves, on Ubuntu 22.04 without the game. Reports are welcome.

Build `gin-tonic-america-linux-x86_64.tar.gz` from source, extract it into a new folder and start `gin-tonic-america-launcher`. You need Proton with [umu-launcher](https://github.com/Open-Wine-Components/umu-launcher), or Wine with vkd3d-proton. The [Linux guide](linux/README.md) has every step. Updates on Linux are installed by hand.

## Report a problem

Use the [bug report form](https://github.com/ardu01/gin-tonic-america/issues/new/choose). Remove names and personal paths from logs before you attach them. Do not send problems with this version to the projects it is based on.

## Requirements

- Windows 10 or 11 (64-bit) and a processor with AVX2. For Linux, see [above](#linux-experimental).
- An NVIDIA RTX card with 8 GB of video memory or more. AMD Radeon RX 6000 and newer, and Linux, are experimental.
- Your own copy of the Xbox Series title. No game files are included.

Everything else, such as settings, HDR, mods, ultrawide, controls, Linux and troubleshooting, is in the [guide](docs/gin-tonic-guide.md).

## Build from source

You need Rust through rustup, Visual Studio Build Tools with the C++ workload and Windows SDK, the DirectX Shader Compiler, Node.js 24 and pnpm 11. NSIS is needed only for the installer.

```powershell
.\scripts\check.ps1            # Run the checks
.\scripts\build-release.ps1    # Build the package into dist\
```

Details are in the [guide](docs/gin-tonic-guide.md#build-from-source).

### Optional native Windows runtime

The [native build guide](native/README.md) covers the separate, opt-in Windows package based on [Hustler by CoinTosser and contributors](https://git.gtahub.st/skodar/CoinTosser/src/commit/9defafee4e0b46765a5570410f801e10ba3e9fa3). Pass `--native plan` and a game folder to preview a launch. Starting normally keeps the current renderer, settings and saves. See [credits, changes and licenses](native/NOTICE.md).

## Modified version

This is a modified version. The original project has shut down. Its continued version was modified from 2026-12-22 and published as 1.1.4 (commit `0209b943`, 2026-12-29). GIN TONIC AMERICA 1.1.4 was made from that commit on 2026-12-29, carrying over the changes of GIN TONIC AMERICA 1.0.2 (made on 2026-12-25 from its 1.0.2, commit `b585238a`): it changes the name, the icon, the file names, the links and some names in the texts, and turns off the search for updates. It is not a release of either project, and neither supports it.

The licence is **GPL-3.0-or-later**, as for the original. See [LICENSE](LICENSE). The licence texts of bundled libraries are in the `licenses` folder of the package.

No game files are included. Some shaders in [`shaders/replace`](shaders/replace) are adapted from translations of the title's own shaders.

## Credits

GIN TONIC AMERICA is built on the work of earlier open-source projects. They are listed under [license and sources in the guide](docs/gin-tonic-guide.md#license-and-sources).
