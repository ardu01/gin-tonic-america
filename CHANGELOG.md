# Changelog

## Unreleased - GIN TONIC AMERICA

- The program, its files, settings folder, environment variables and icon have a new name: GIN TONIC AMERICA. It is a modified version of an earlier open-source project that has shut down, made from its continued version 1.0.2.
- It keeps its settings in a folder of its own and prepares its shaders once more.
- The launcher does not look for updates by itself. New versions are on the releases page of the project.

The entries below are older than the name and use it for the program throughout. Numbers such as #123 are pull requests and issues of the projects this one is based on.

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
