# Aurora

An animated splash screen for KDE Plasma 6 by **MarvinNation**.

[View Aurora on OpenDesktop](https://www.opendesktop.org/p/2385334/)

[Download Aurora 1.1](https://github.com/marvinduranr/Aurora-Splash/releases/download/v1.1/Aurora-1.1.zip) · [Watch the full animation](https://github.com/marvinduranr/Aurora-Splash/releases/download/v1.1/Aurora-1.1.mp4)

![Aurora above the sunlit edge of Earth](previews/Cover.png)

## The visor

![A turquoise visor brightens, glows white at the center, then fades](previews/Visor.gif)

A cool turquoise light builds to a white core, then fades across the armor. The pulse repeats about every two seconds. Six segments track Plasma’s startup stages. The animation runs in QML and respects the desktop’s disabled animation setting. The GIF and video are previews only.

## Install

Download **Aurora-1.1.zip** from the release assets. In the download directory, run:

```sh
kpackagetool6 --type Plasma/LookAndFeel --install ./Aurora-1.1.zip
```

Open **System Settings → Splash Screen**, select **Aurora**, and use the preview button. Click **Apply** to use it at your next Plasma login. Choose your previous splash screen to switch back. Aurora leaves the boot screen, login screen and icon theme unchanged.

For a manual installation, extract the release ZIP into `~/.local/share/plasma/look-and-feel/com.marvinnation.aurora/`. The folder should contain `metadata.json` and `contents/` directly. If you already have a local copy, back it up before replacing it.

## Source and credits

The animation is in [Splash.qml](contents/splash/Splash.qml). The background and visor layers are in the same directory. The launcher thumbnail is in [contents/previews](contents/previews/).

Created by MarvinNation with AI-generated artwork and AI-assisted QML development. The QML code is licensed under [GPL-3.0-only](LICENSE). See [CREDITS.md](CREDITS.md) for artwork details.
