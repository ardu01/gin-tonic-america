# Changelog

## 1.1.4 - Native is the default, multiplayer, and path tracing as an experiment

- The program, its files, settings folder, environment variables and icon have a new name: GIN TONIC AMERICA. It is a modified version of an earlier open-source project that has shut down, made from its continued version 1.1.4. GIN TONIC AMERICA 1.0.2 was made from its 1.0.2.
- It keeps its settings in a folder of its own and prepares its shaders once more.
- The launcher does not look for updates by itself, so the choice between Stable and Beta described below has no effect. New versions are on the releases page of the project.

Entries in this file use the name GIN TONIC AMERICA throughout. Numbers such as #123 are pull requests and issues of the projects this one is based on.

This version includes everything from the three betas below. New since Beta 3:

- **The Renderer setting is back on the Graphics page.** In Beta 3 only the search found it. Reported in #804 and #855.
- **Native does what Legacy does in many more places:** the settings of the launcher reach it whole (display, VSync, sharpening, texture cache, draw distance, crowds, intro videos, cinematic bars and more), it reads controllers through SDL if you choose that, keeps photo mode and phone photos, saves in the same way and protects older saves before it changes them, and ends without losing the last save. By **Ibn_razzi** (#340), with work by the authors its commits name.
- **The benchmark measures the renderer you play with**, also Native, and names it in the history and in reports. By **Ibn_razzi** (#340).
- **Stable and Beta in the launcher:** choose which releases it offers, and go back to an earlier one. An update now takes away files that only the old version had, and brings everything back if it cannot finish. Saves, mods and settings are not touched. If you run a finished version, you stay on Stable until you choose otherwise. By **Sinkleberg** (#827).
- **Native with little video memory:** file textures nobody uses go sooner when the card is short of memory, two loads of the same texture share one copy, and small buffers use their space better. By **Sinkleberg** (#846, #848, #831).
- **Native, to try out:** `LARP_PC_IDLE_TARGETS=1` moves pictures the game has not used for a minute to the PC's memory when the card is full. Off by default. By **Sinkleberg** (#849), from **Darner** by **relaymlg** and **trustno1-coder**, with a hint from **awwab12**.
- **Processors with up to 6 cores, or with fast and slow ones:** the helpers that unpack files in Native leave more time to the game. By **Sinkleberg** (#833).
- **Sound takes less processor time:** decoding is quicker in both renderers. By **Sinkleberg** (#812).
- **Path tracing pauses Neural Rendering** while it runs, which gives its video memory back. Your setting returns afterwards. By **Sinkleberg** (#811).
- **Sound off in the background**, for the optional stereo output: `LARP_BG_MUTE_STEREO=1`. By **Sinkleberg** (#822).
- **The launcher counts the mods** that loaded or failed, once per game. By **Sinkleberg** (#843). **Quit Game** shows the versions of its two add-ons only if their files are the ones it installed (#821).
- **Linux:** a report about a graphics failure asks for the versions of Proton and vkd3d-proton. By **Sinkleberg** (#820).
- **Smaller changes** by **Sinkleberg**: #832, #834, #835, #836, #837, #838, #839, #840, #841, #842, #845, #847.

Native's HDR, Ray Reconstruction, FSR, XeSS, reflections, Neural Rendering, mods, Frame Warp, sharpening, texture sharpness, Anti-Lag 2 and color settings are **Sinkleberg**'s work from #435, #437, #438, #440, #441, #442, #445, #446, #452, #454, #455, #456, #457, #458, brought together by **Ibn_razzi** in #340.

**Known problems in Native:** on some NVIDIA cards the graphics card stops after 20 to 50 minutes and the game closes. The cause is not found yet. Water, some glass and shadows under cars can look wrong, and Neural Rendering can stop. If that happens to you, choose **Settings → Graphics → Renderer → Legacy**.

## 1.1.4 Beta 3 - Native is the default, and multiplayer with FasterMP

This beta includes everything from the two betas below.

- **Native is the new default renderer, and Normal is now called Legacy.** New installations with a GeForce RTX or Radeon RX 9000 card start on Native. If you already play, the launcher asks you once and changes nothing without your yes. Its first start prepares shaders for several minutes. You can switch at any time under **Settings → Graphics → Renderer**.
- **Stay on Legacy** for path tracing, on Linux, and on other graphics cards. With 8 GB of video memory or less it can also be the better choice, because Native needs about 0.4 GB more.
- **Mods in Native:** some mods, such as **Achievements**, crashed the game right at the start, because they took one of Native's libraries for the game. All four players in our reports who used it with Native had this crash. The libraries have another name now. Whether each mod does its job in Native still depends on the mod.
- **Crashes inside a mod** are named as such in the launcher, with the mod's file name.
- **The benchmark uses VIrage 1.0.0** by the **VIrage team**. The next benchmark downloads it (9.5 MB). It still measures Legacy, and the page now says so. Results of VIrage 0.7.3 stay visible but are not compared with new ones, because 1.0 measures frames in another way and two tracks changed. VIrage no longer records program names, so the launcher cannot name the programs that kept the PC busy.

**NVIDIA with DLSS frame generation:** please use driver **617.42**. In our reports of the last day, 29 % of the crashes with 621.47 were one fault inside that driver, and none with 617.42. The change against it in Beta 1 did not help.

- **A Multiplayer page:** install FasterMP there, choose your name and a server, and press **Play online**. The game joins that server once the world has loaded. FasterMP loads only in a game you start with **Play online**. Every other way to start leaves it out, also if you had put its files into the `mods` folder yourself. The launcher asks before it downloads FasterMP from its authors' site, and installs it only if they signed it. It is not part of our download. FasterMP is made by [its own team](https://git.gtahub.st/FasterMP/FasterMP), so please report problems with servers there. Its usage counts stay off in games you start from our launcher.
- **Legacy renderer, ray tracing on NVIDIA with less video memory:** the corners of triangles are read from the graphics driver's own structures instead of a copy. A short test at the start decides whether your card can do it; if not, all stays as it was. In our 4K city flight it saved 0.26 GB at the same speed. `LARP_RT_NVAPI_NATIVE=0` turns it off. By **Sinkleberg** (#737), from **vcrr** by **sh4rron**.
- **Mouse cursor on the weapon wheel:** hold Tab and point at a weapon. The arrow now shows there, as it already did on the menus, and the box you point at is picked. With a controller in hand it stays hidden until you move the mouse. In both renderers. The idea and the measured boxes are from **PengVIn** by **joshdude**.
- **A USB or Bluetooth device that does not answer** could stop the game while it loaded, if **Quit Game in the pause menu** was on: the search for controllers never ended, and that add-on waited for it. Legacy now stops asking after 4 seconds and starts without that part of the search. A controller that only the old DirectInput knows is missing in that run. If the game still stops there, the launcher names the device as the likely reason instead of the shaders. We found this in a player's log and have no such device here, so this is tested only with a simulated one.
- **The game starts again when an old folder is gone:** if the launcher still remembered the shader folder or the MFG Unlocker file of a deleted installation, it stopped with "Select a shader replacement folder" or "Select an existing .dll file". It now uses its own files.
- **White rooms and floors that reflect the sky:** if the chosen shader folder had no ray tracing shaders, for example a folder with source files from another launcher, the game ran with broken light and only the log said so. The game now uses its own shader folder then, and a message appears if that one is incomplete too.
- **Native, lights and shadows at night** no longer flicker for single frames on NVIDIA cards. The driver returned an old value for the strength of a lamp's shadow. By **dinkaden** (#754).
- **Native on Radeon, faster:** the data of each frame is back in the card's own memory. The author measured about 4 % more FPS on an RX 9060 XT. By **akswfwq** (#779).
- **Native, FSR frame generation** no longer holds up the game, which cost up to half the FPS, and its colours in HDR are right. By **akswfwq** (#781).
- **Legacy renderer, video memory:** tighter blocks for textures, unused ones make room sooner, and freed memory is given back faster when the card is full. In our 4K city flight this made no measurable difference, not even with the memory of an 8 GB card. By **Sinkleberg** (#738, #740, #741, #742, #743, #744).
- **Legacy renderer, small fixes** by **Sinkleberg**: #332, #514, #515, #516, #532, #534, #550, #554, #584, #597, #626, #637, #639, #654, #658, #660, #661, #662, #663, #675, #677, #684, #687, #689, #698.
- **Launcher, small fixes** by **Sinkleberg**: #352, #357, #430, #513, #556, #561, #566, #567, #571, #572, #581, #582, #586, #641, #655, #664, #676, #683, #685, #688, #694, #695, #696, #719, #771, and by **ZekyFraise** (#783).
- **Native, F10 as in Legacy:** the same seven tabs, key bindings, controller buttons and mouse control. By **Ibn_razzi** (#340).
- **Native, settings that now work:** all Neural Rendering, HDR and DualSense options, Frame Warp and smooth lamp shadows without a restart, DLSS and Ray Reconstruction presets, first-person view in vehicles, and the choices you made in the launcher. By **Ibn_razzi** (#340).
- **Native, frame generation and latency:** 5x and 6x where the graphics card reports them, generation pauses on pictures it cannot use, and several fixes for Reflex and XeLL. By **Ibn_razzi** (#340).
- **Native, faster with DLSS:** it now picks the DLSS model that fits the quality mode, as the Legacy renderer does. In our 4K city flight with DLSS Quality on an RTX 4070 SUPER that gave 37 instead of 34 FPS and about 0.35 GB less video memory. That is as fast as the Legacy renderer there, with about 0.5 GB more video memory. By **Ibn_razzi** (#340).
- **Native, NVIDIA Reflex is off by default:** in our 4K city flight that gave 39 instead of 37 FPS and far fewer uneven frames. Input lag can be a little higher, which we did not measure. Turn it on under **F10 → Graphics → NVIDIA Reflex** if you prefer that. DLSS frame generation still turns it on, because it needs it. Nothing changes if you chose a value yourself, or in Legacy.
- **Native, video memory:** textures and buffers are packed closer together, and empty reserves make room first when memory is short. Our 4K city flight showed about 0.1 GB less, which is close to what varies between flights. By **Sinkleberg** (#739), with ideas from **Hustler** by **CoinTosser** and **Darner** by **TrustNo1**.
- **Native, 4K with DLAA and Ultra settings** no longer stops at the start for lack of room for its pictures. By **Sinkleberg** (#521), from **Darner** by **TrustNo1**.
- **Native, small fixes** by **Sinkleberg**: #518, #519, #527, #555, #558, #559, #560, #565, #568, #570, #575, #576, #577, #578, #579, #583, #585, #591, #592.
- **Native, processor cores, to try out:** `LARP_CORES=fast` keeps the game on the processor cores with the largest cache, or on the performance cores. Off by default, because it was 2 % slower on our Ryzen 9 7900X3D. By **Sinkleberg** (#769).
- **Mouse in the menus:** a click stays with the item you pressed even if the mouse moves a little, and turns of the mouse wheel no longer go to the wrong action. By **Sinkleberg** (#596, #580).
- **Native, raw reflections** for Ray Reconstruction, as an option. By **Ibn_razzi**, from **Beer** by **Foxhound** and the port by **tomk134** (#340).
- **The first start of native prepares its shaders again**, which takes several minutes.

## 1.1.4 Beta 2 - The native renderer catches up

This beta is about the native renderer. It is still an option under **Settings → Graphics → Experimental → Renderer**, and **Normal** stays the default. The plan is that native replaces it one day, so please test it and report what breaks.

- **Native now has what it lacked:** HDR, DLSS Ray Reconstruction, FSR and XeSS with their frame generation, Neural Rendering, sharpening, full-detail reflections, Reflex 2 Frame Warp and Anti-Lag 2. By **Sinkleberg**, brought together by **Ibn_razzi** (#340), with a fix for 3x and 4x frame generation on full cards by **Shorty** (#647).
- **Native, mods and wide screens:** mods, VISE packages and ultrawide resolutions work. We tried 21:9 and 32:9 in the game, mods not yet. By **Sinkleberg** (#446).
- **Native on Radeon RX 9000** is open again. The graphics card stopped responding because it was given rays into structures that were not built yet. By **ChefKoch** (#444), confirmed by **akswfwq** on an RX 9060 XT. RX 6000 and RX 7000 stay closed until someone has tried them: set `LARP_NATIVE_RADEON=1` under custom environment variables to help on an RX 7000.
- **Native on Windows 10 22H2 and Windows 11 before 24H2:** shaders are prepared with the Direct3D that comes with GIN TONIC AMERICA. By **ChefKoch** (#443), who tried it on Windows 10. Windows 11 23H2 is not tested.
- **Native, 8 GB cards:** two fixes for textures that were moved over and over when video memory is full, by **awwab12** (#634) and **Shorty** (#650), and render targets now go before textures, by **Sinkleberg** (#429).
- **Native, picture and loading:** fixes for far windows, reflections, shadows, lamps, broken triangles and reads from the disk, by **Sinkleberg** (#434, #488, #511, #520, #523, #526, #542, #589, #627, #638, #640), **akswfwq** (#629) and **Shorty** (#644).
- **Native, crashes:** two rare ones while streaming and when a graphics setting changes, adapted from **Darner** by **TrustNo1** and brought here by **Shorty** (#645, #646), and one in dense crowds and traffic, by **Sinkleberg** (#465).
- **Native, fewer freezes from shaders:** shaders the game asks for during play are compiled right away and several at once. In the author's sessions with shootouts the waiting fell from 5.4 seconds to under half a second. In our city drives it may cost a little of the 1% low. `LARP_PC_PIPELINES_SOON=0` turns it off. By **akswfwq** (#630).
- **Native, incomplete installations** are noticed before the start. By **Sinkleberg** (#442).
- **Native is not faster yet:** in our city drive at 4K from 1440p it ran at 34 instead of 36 FPS, with about 1 GB more video memory.
- **Native, F9:** the performance display is now the same as in the normal renderer, with **Native** on it. It also counts the frames that FSR and XeSS generate.
- **Normal renderer, video memory:** two buffers are now given back: one of Frame Warp after the picture size changes, and one of the sharpening filter when FSR goes back to its own. By **Sinkleberg** (#656, #657).
- **Not in native yet:** path tracing and Linux. We are still looking for the cause of flickering lights that some players see (#633, #569).
- **The first start of native prepares its shaders again**, which takes several minutes.

## 1.1.4 Beta 1 - Path tracing as an experiment, and a better native renderer

- **Path tracing, an experiment, off by default:** sunlight, lamps, bounced light, reflections, glass and water are worked out with rays and cleaned by DLSS Ray Reconstruction. Turn it on under **Settings → Graphics → Experimental → Path tracing**. NVIDIA RTX, Windows and the normal renderer only, and heavy on the card. DLSS is switched on for it and frame generation off. In the game **F1** opens its menu, **F2** shows both halves side by side and **F3** switches it on and off. From [VIPT](https://github.com/noasden/VIPT) 0.3.4 by **noasden** (GPL-3.0). Its shaders are compiled again from source, and its own launcher and the restart from the F1 menu are left out.
- **Native renderer, frame generation:** RTX 20 and 30 cards can now use DLSS frame generation, and RTX 40 cards 3x and 4x, with the MFG Unlocker or DLSS INT8 as in the normal renderer. Tested with 3x on an RTX 4070 SUPER; RTX 20 and 30 are not tested yet. Reflex stays on where a card is refused frame generation. By **ciborg900** (#448, #450). Reported by **wolrkaiser** and **OBi** on Fluxer.
- **Native renderer, sharper textures with DLSS:** textures were picked for the lower resolution DLSS starts from, so they looked blurry. They are now picked for the resolution you see. `LARP_SECONDARY_MIP_BIAS=off` gives the old look. By **Sinkleberg** (#456).
- **NVIDIA, a possible fix for the crash with DLSS frame generation:** calls to frame generation and showing a picture no longer overlap, frame generation is switched off in order after Alt+Tab, when minimized and when the size changes, and empty picture sizes are no longer passed on. We cannot reproduce the crash, so your reports decide whether it helps. By **Sanjxz** (#261).
- **Skipped shaders are loaded later:** when Windows is short of memory, the start skips prepared shaders, and the game can stop for a moment when it first needs one. Those it has drawn before are now loaded in the background from 20 seconds after the start, while 1 GB is free. In our two test drives this ran without errors, but neither drive had to wait for a skipped shader, so fewer freezes are not proven. A larger page file is still the real fix. `LARP_PRELOAD_LATER=0` turns it off.
- **Series X is the default console quality** for new installations and new default settings. If you already use GIN TONIC AMERICA, your choice stays. Series S is still recommended for cards with up to 10 GB. New installations also start on the **Quality** preset, so nothing is hidden and the picture is sharper than with Auto.
- **Quality presets say what they remove:** Max FPS, Performance and Balanced show fewer people and cars and a shorter view distance. Only Quality and Max Quality show everything.
- **PortWatch test**, a new preset with what a report to [PortWatch](https://portwatch-vi.xyz/lab/) asks for: 4K output from 1440p, ray tracing on, no frame generation and the FPS on the picture. The next preset brings your settings back.
- **Shorter logs without your name:** on slow PCs nearly every frame wrote its own line. In a ten minute log from an 8 FPS PC these made 2.2 of 2.5 MB. Now up to three slow frames in five seconds are written one by one and the rest is summed up. `last-run.log` and `launcher.log` no longer contain the user name from folder paths.

## 1.1.3 - A startup crash fixed, and repairs for the native renderer

- **Native renderer, Radeon cards:** the launcher keeps it closed on all Radeon cards for now. On RX 7000 and 9000 the graphics card often stopped responding within a minute. To help us test it, set `LARP_NATIVE_RADEON=1` under custom environment variables.
- **Native renderer, first start:** the launcher stays open and shows how far the shaders are. It said that the game was running and minimized itself, although the preparation takes several minutes.
- **Native renderer, F10:** the game no longer crashes on the page for keys and mouse when mouse and keyboard control is off. Reported by **YourDevil54** (#537).
- **Native renderer, crash reports** name the work at which the graphics card stopped, from the second start after such a crash. This was switched off by mistake.
- **Native renderer, wide screens:** the picture is no longer stretched on 16:10, 21:9 and 32:9 screens. It keeps its shape, with black bars. By **Sinkleberg** (#430).
- **A crash about 12 seconds after the start** (`+0x31f50`): the game could ask for memory before it had set it up. It now waits for it. 28 of 1013 PCs in our sample of 1.1.2 reports had this crash. Ported from **Darner** by **trustno1-coder** and brought here by **Sanjxz** (#274), with a guard for a missing list in mission scripts.
- **NVIDIA crash with DLSS frame generation:** the advice now says that 2x is safer. Of the PCs with a 621 driver that sent a report, 33% had this crash with 2x, 52% with 3x and 59% with 4x.
- **Memory warning:** it said that system memory is low although many GB were free. What runs out is Windows' limit for RAM and pagefile together. It now says so and points to the fix. Reported by **travalorfr** on Fluxer.
- **Crash messages:** more freezes are recognized as freezes (`+0x29e0880`).

## 1.1.2 - An experimental native renderer, and help for the NVIDIA crash

- **Native renderer, experimental and off by default:** **Settings → Graphics → Experimental → Renderer**. It draws straight from the game's own data. In our test flights it was as fast as the normal renderer, with steadier frames on the open road and up to 0.4 GB more video memory. It needs Windows 11 24H2. HDR, Ray Reconstruction, Neural Rendering, FSR, XeSS and mods do not work with it yet, and it crashes on some cards. Your saves are backed up before it starts. The launcher keeps it closed on Radeon RX 6000 cards, where it does not run. From **Hustler** by **CoinTosser** and contributors, brought here by **Ibn_razzi** (#340).
- **NVIDIA with DLSS frame generation:** the launcher warns you about the 621 drivers and names a better one. Of 954 PCs with such a driver that sent a crash report, 340 had crashed inside the driver. With 617 it was 5 of 75. The switch from Beta 3 did not help, so it is off again (`LARP_D3D12_BG_MODE`).
- **Clearer crash messages:** the launcher recognizes this driver crash in more cases, also when Windows is the only one who saw it. It also says what a graphics card lacks for the native renderer, by **ciborg900** (#408).
- **Resizable BAR** is a setting under **Settings → Advanced → Performance**. It follows your BIOS.
- **Everything from the betas below:** the fix for AMD memory use, more FPS when the processor is the limit, mod packages for VISE, Anti-Lag 2, the Max Quality preset, MFG-Unlocker 1.8.1 and reports that show how the game ran.

## 1.1.2 Beta 3 - A memory fix for AMD and fewer crashes with DLSS frame generation

- **AMD cards no longer fill their video memory within a minute.** The crash protection from Beta 1 kept freed memory for good, up to 20 GB. **Sinkleberg** found and fixed the cause (#358). The protection is off until AMD players confirm it, `LARP_HOLD_FREED=1` turns it on. Reported by **RandonBLu** (#298), **branson** (#370) and **some1sm**.
- **NVIDIA cards with DLSS frame generation** should crash less often. The switch from Beta 2 (`LARP_D3D12_BG_MODE=commit`) is on by default now. With it, **DistaNn** played 46 minutes, after three crashes within minutes without it (#132). `LARP_D3D12_BG_MODE=default` turns it off.
- **Graphics presets no longer turn on frame generation.** They leave it as you set it. It adds delay, and with DLSS it is part of our most reported crash.
- **F9 counts only generated frames that were really shown**, also right after Alt-Tab.
- **Reports show how the game ran**: average and lowest FPS of the session, how they changed over time, and the video memory. To report low FPS, use **Settings → Launcher → Send a report**. Suggested by **Masonexe** on Fluxer.

## 1.1.2 Beta 2 - More FPS when the processor is the limit

- **About 7% more FPS on 6 cores, with the same picture.** The game program is built with training data from recorded play, as the original's releases were. Three flights each, limited to 6 cores (1080p, DLSS Performance, Series S): 69.6 instead of 64.8 FPS. On 12 cores we measured 2 to 3%.
- **Better advice when the processor is the limit.** The game said that lower graphics won't help. It now names what does: draw distance and traffic. On 6 cores (1080p, DLSS Performance, Series S), 70% draw distance with half the people and traffic made 74 instead of about 60 FPS.
- The launcher marks the **Performance** preset as **Recommended for your CPU** on processors with up to 12 threads.
- **Crash reports** name the place when a driver or a library stops the game without a word (`0xC0000409`). The launcher reads the file name and position from Windows' own log.
- Programs or players that limit GIN TONIC AMERICA to some processor cores no longer make it start threads for all of them.

## 1.1.2 Beta 1 - Mod packages, help for AMD and a Max Quality preset

- **Mods → VISE → Packages** lists mods that come as one folder with a `vise.mod.json`, with their name, version and program files. Each has a switch and belongs to the mod profile. The launcher only knew single plugin and script files. Suggested by **TheNewGuy89** on Fluxer.
- **AMD cards** keep freed graphics memory until the work that still uses it has run. This should make crashes with `0x887A0006` rarer. Reported by **maurimusic4** (#137) and **some1sm** (#153), ported by **Sanjxz** (#71). `LARP_HOLD_FREED=0` turns it off.
- **AMD Anti-Lag 2** can be turned on in the F10 menu. It is off by default and pauses while frame generation runs. By **Selene0623** (#182), suggested in #104.
- **MFG-Unlocker 1.8.1** replaces 1.7.3 (#12). The launcher swaps the old file by itself. A file you put there yourself stays.
- **Max Quality** is a new graphics preset for high-end cards: full resolution with DLAA, or its FSR counterpart, and more detail in the distance. Suggested in #13.
- `LARP_STEREO_AUDIO=1` sends the sound through Windows' normal output, so that equalizers such as Realtek, Nahimic or Equalizer APO should work. Surround sound becomes stereo, so it is off by default. By **S3RAPH-1M** for the original GIN TONIC AMERICA, suggested by **OrionFalls** (#59).
- **37 small savings** in processor time and memory. In our test flights the FPS stayed the same. By **Ibn_razzi** (#140 to #184).

## 1.1.1 - Fewer crashes with NVIDIA frame generation

- **NVIDIA cards with DLSS frame generation** may crash less often. The driver could stop when two threads used the same new shader for the first time at the same moment. Now they take turns. We could not reproduce the crash ourselves, so please tell us if it helps. Reported with careful tests by **DistaNn** (#132). `LARP_PSO_FIRST_BIND_LOCK=pso` brings back the earlier way.
- **Crash reports** now keep the part that matters: where the game crashed, and what every thread was doing when it froze.

## 1.1.0 - Help for full graphics cards, fixes from the community and crash reports

- **Explosions should no longer stop the graphics card.** One particle effect could be given far more work than a card can do in one go, for example at the boats in chapter 5. Found and explained by **firewaterburn12345** (#17), fixed by **samblian** (#25).
- **Raw reflections at native 4K** should no longer ghost. Reported by **zy77329** (#15), fixed by **samblian** (#27).
- **Raw reflections** keep very bright spots instead of turning them black, by **Bionov** and **FIocker** (#31), and flicker less when a frame is missing, by **recompdev** and **sanjxz54** (#46, #76).
- **DLSS** samples more positions per pixel, above all with Ray Reconstruction, for a calmer picture. By **Logan**, **finn** and **sanjxz54** (#48).
- The launcher remembers that the shaders are prepared. It said **Not checked** after every restart. Reported by **bruno32600** (#118).
- `LARP_4K_UI_PLANE=1` lets **Reflex 2 Frame Warp** work at 3840x2160. Suggested by **aboba228** (#43), by **lixonik** (#53).
- **Quit Game** shows the installed versions of its add-ons. Suggested by **Iahim** (#106).
- **The benchmark says which programs keep the PC too busy.** It refuses to start or marks a run as disturbed when other programs use more than 15% of the processor or 20% of the graphics card, but did not name them. It also says so when a run failed because the game window was closed.
- **Texture loading on processors with a few slow cores** (such as 6 fast and 4 slow) is no longer tied to the slow cores, where it could come too late. `LARP_DSTORAGE_ECORES=1` brings the old way back. By **grosterr** (#30).
- **Nearly 50 small savings for the processor** in copying, binding, streaming and memory bookkeeping, by **Ibn_razzi** (#62, #64, #75, #79, #81, #84, #86, #87, #88, #89, #90, #91, #92, #93, #94, #95, #96, #99, #100, #101, #102, #107, #108, #109, #110, #111, #112, #113, #114, #115, #116, #117, #119, #120, #121, #123, #124, #125, #127, #128, #129, #130, #131, #134, #135, #136, #139), **lixonik** (#50, #51) and **ERROR890** (#45). In two test flights the frame rate stayed the same as in 1.1.0 Beta 2.
- **Trigger vibration** reaches Xbox controllers and others that support it, by **Ibn-batutta** (#24).
- **Reflections** no longer flash in another colour on objects drawn in groups (#69), and ray tracing sees objects that were built in the same step (#74). By **Sanjxz**.
- **Hair** keeps the right strand width at low frame rates, by **recompdev** (#49).
- **Frame generation** keeps its history unless the camera really cuts, and FSR no longer loses a reset, by **ERROR890** (#54). It also finishes open work before it pauses, by **xicvz** (#32).
- Fewer endless waits when the game's lighting work is split, by **lixonik** (#52), complete mesh dispatches, by **Sanjxz** (#44), and a safer read-back, by **vanya890** (#42).
- **Send crash reports**, if you want to. The launcher asks once and sends nothing without a yes. You can read a report first and change your answer under **Settings → Launcher**. Names, paths and network addresses are removed.
- Closing the game with Alt+F4 is never shown as a crash any more, even when something goes wrong while the game closes.
- **Cars no longer smear or flicker at the rear bumper and shadow with FSR frame generation.** At speed, the generated frames moved the car's lower edge and its shadow along with the road. Reported by **u/iIVANFULL** on Reddit for an RX 6700 XT. The smeared band along the edges of the screen while the camera moves is gone as well. The fix is by c0ldpiston (upstream #1604). It works with FSR 3.1 frame generation, which every card before the RX 9000 series uses. FSR 4, DLSS and XeSS frame generation are unchanged. `LARP_FG_CAR_FIX=0` and `LARP_FG_EDGE_FIX=0` turn the two parts off.
- Search the settings for **new** or **updated** to list what recent updates added or changed, also after the tags were cleared. The switch is now called **Clear New and Updated tags on exit**, because it always covered both. Suggested by **Iahim** (#4).
- The launcher warns about **Frame generation** at 3× or 4× together with **VSync**. Generated frames count toward the display's refresh rate, so 3× at 60 Hz leaves only 20 real frames per second. Found through a report by **Iahim** (#5).
- **First-person view can be limited to vehicles.** The new choice **In vehicles** switches to first person when you get in and back when you get out. **F7** turns the chosen view off and on. Suggested by **bruno32600** (#9).
- **The frame rate limit is 60 FPS by default.** The launcher said so before, but **Auto** kept the game's own limit of 30 FPS. Whoever never touched the setting now gets up to 60. Choose 30 in **Settings → Display** for the old limit.
- **Settings → Advanced → Environment variables** passes extra `LARP_` variables to the game, for example `LARP_KILLS_GO_ON=all` against blocky tree outlines on RX 6000 cards. Suggested by **vuduc810** (#6). They stay out of shared profiles.
- **Smooth lamp shadows** no longer shows a fine grid in the soft edges right after a quick turn of the camera. Reported by **sYnapZiX** (#1).
- **Use High performance GPU** under **PC recommendations** works while the game is running. It stopped with "This GIN TONIC AMERICA installation is already in use", although it only sets the graphics card for the next start.
- The README explains the portable mode with `gin-tonic-portable.txt`. Suggested by **Iahim** (#10).
- **System → Runtimes** no longer calls DirectX, SDL or another package missing when only its license text is not there. Reported by **Iahim** (#12).
- **Xbox controllers no longer get the PS5 vibration volume.** Since 0.9.2 every controller did, which could make the vibration far too strong. Reported by **saga** (#23).
- **Copy diagnostics** keeps the start of very long lines. It left out the line that says why the graphics card stopped, just when the crash details were on.
- **The benchmark shows the peak VRAM of every run**, in the history, the details and the picture report. Runs from 1.0.2 and earlier show it too, if they recorded it.
- The benchmark explains what to do when Windows reports no load figures ("Windows load counters stopped responding"), with the commands that rebuild the Windows performance counters.
- **The launcher recommends the Performance preset for cards of up to 8 GB.** In a flight through the city it gave 18% more FPS (73.2 instead of 61.8), a better 1% low and 0.4 GB less VRAM than DLSS Quality with full draw distance, crowds and traffic. Measured on Series S at 1440p with an RTX 4070 SUPER limited to 8 GB.
- **Nearly full graphics cards keep the game's most used data.** Windows could move about 174 MB that every frame needs to the PC's memory when the card had to make room, which made every frame slower from then on. With that data in the PC's memory, the same flight ran at 47 instead of 61 FPS (Series S, 1440p, DLSS Quality, RTX 4070 SUPER). While the card has room, nothing changes. The fix is from **Baphomet**'s work on [Darner](https://git.gtahub.st/TrustNo1/Darner/pulls/1180) (GPL-3.0-or-later).
- **Both programs say what they are** in Explorer under **Properties → Details**. The game's program said nothing and the launcher still named the original project, which can look suspicious to virus scanners.
- The library that reads JSON is updated to `serde_json` 1.0.157. Deliberately broken data could have crashed the older version (RUSTSEC-2026-0650).
- Building from source fetches 13 files of AMD's FidelityFX SDK 2.4.0 once, with `scripts/fetch-ffx.ps1` or `linux/fetch-ffx.sh`. See [patches](patches/README.md).

## 1.0.2 - Linux package, Quit Game and smoother shadows

- **Quit Game in the pause menu**, under **Settings → Game**. It is off by default and an optional download: the launcher asks first, then fetches NativeQuit and the mod loader VISE from their own release pages and checks both files. It saves, then closes the game. Windows only.
- **Settings → Launcher → One long page** can be turned off. The launcher then shows separate pages again, and only the menu switches between them.
- **Settings → Launcher → Play page** can be turned off to hide that page. The Play button stays in the bar at the bottom of the other pages.
- **New** and **Updated** tags mark the options that an update added or changed. They are cleared on exit once you have opened their section. Turn off **Settings → Launcher → Clear New tags on exit** to keep them.
- There is now a package for Linux, `gin-tonic-america-linux-x86_64.tar.gz`, with the same launcher as on Windows. It runs the game through Proton or Wine. **It is experimental: nobody has played this build on Linux yet.** The [Linux guide](linux/README.md) explains the setup.
- **Shadows of lamps no longer show dark squares** and patches of light with **Ray-traced local shadows** on Medium or higher. The fix comes from the Jaxe project. Tested on an RTX 4070 SUPER with High. The first start after the update takes longer once.
- **Settings → Graphics → Smooth lamp shadows** also softens their grainy edges. It is on by default, works with **Ray-traced local shadows** on Medium or higher, and can be turned off there or in F10. A change applies at the next start. The default level of the shadows, Low, looks as before. There, the grain gets weaker with less **Sharpness**.
- **F10 asks before it switches the upscaler.** The arrows only show another one. Enter, A or Cross applies it, and so does a click on the row. Moving on without that keeps the one in use.
- Frame generation can be turned on under Linux again. The launcher had kept it locked to off (#2). Not yet confirmed in the game on Linux.
- On Linux laptops with two graphics cards, the launcher shows the one used for games by itself, and the version of the NVIDIA driver (#2).
- The desktop shortcut on Linux is called **GIN TONIC AMERICA**.
- The benchmark runs without VISE, so that add-ons do not change its results.
- The launcher unpacks downloads with a newer version of its ZIP library, zip 9.0.5. The weaknesses reported in the old one could not be used through the launcher as far as we know.

**Next:** the release after this one will be about using less of the processor.

## 1.0.1 - One long page

- **Play**, **Settings**, **Saves**, **Mods** and **System** are now one long page. You scroll from one to the next without a stop. The menu shows where you are, and a click on it scrolls there.
- The sections of **Settings** and **System** stay at the top while you scroll through them.
- An import or a change of the save folder no longer stops when you go to another page meanwhile.

## 1.0.0 - First release of the continued version

The original project has shut down. This is the first release that continues it. The [README](README.md) lists everything that differs from the original.

- The launcher has a new look. It opens on a **Play** page, the mouse wheel moves through the pages, and items fade in.
- The performance panel (**F9**), the settings (**F10**) and the messages in the game have the same new look.
- New file names. The launcher moves saved settings to the new program.
- The links to the original's website, chat and donation page are gone. One link opens this project.
- **System → Benchmark** uses the official release of VIrage.
- Versions start again at 1.0.0. Earlier versions of this fork do not find this update, so install it by hand once.
