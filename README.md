**English** | [한국어](Translations/ko/README_ko.md) | [繁體中文](Translations/zh-Hant/README_zh-Hant.md) | [日本語](Translations/ja/README_ja.md) | [Français](Translations/fr/README_fr.md)

![Brooklyn](Design/logo.jpg)

> Screen saver based on the animations presented during the **[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)** (October 30, 2018) at the Brooklyn Academy of Music, Howard Gilman Opera House.
>
> Originally created by [Pedro Carrasco](https://github.com/pedrommcarrasco). This fork keeps it working on current macOS.

<p align="center">
    <img src="Design/showcase.gif" alt="Brooklyn showcase"/>
</p>

[![Build](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml/badge.svg)](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/benbenbang/Brooklyn)](https://github.com/benbenbang/Brooklyn/releases/latest) [![License](https://img.shields.io/github/license/benbenbang/Brooklyn)](LICENSE)

## About this fork 🍴

The [original project](https://github.com/pedrommcarrasco/Brooklyn) stopped at 2.1.0 (2020), which no longer behaves on macOS Sonoma and later. This fork fixes that:

| Area | Change |
|---|---|
| macOS 14+ | Quits the `legacyScreenSaver` host about 2 seconds after the screen saver stops, so the video does not keep playing in the background and new preferences apply next time. macOS 26+ then starts an idle replacement host, which uses no CPU |
| Preview & lock screen | The video stays centred when macOS resizes the view (System Settings thumbnail, lock screen) |
| Playback | Each display and the System Settings preview no longer re-queue each other's videos, which made memory grow without bound |
| Builds | Universal (Apple silicon + Intel), macOS 14 deployment target, no bundled Swift libraries |
| Distribution | Signed with a Developer ID and notarized by Apple, so Gatekeeper opens it without warnings |
| Install | Homebrew cask from the [`benbenbang/forge`](https://github.com/benbenbang/homebrew-forge) tap |

## Features ✅

* No internet connection needed
* Light & Dark theme
* Select which animations you want to see
* Loop each animation as many times as you want
* Play the animations in random order

<p align="center">
    <img src="Design/preferenceMenu.png" alt="Brooklyn options"/>
</p>

## Installation 📦

### Homebrew 🍺

```shell
brew tap benbenbang/forge
brew install --cask benbenbang/forge/brooklyn
```

If you still have the old cask from Homebrew's official tap, remove it first with `brew uninstall --cask brooklyn`.

### Manual :hand:

1. Download `Brooklyn.saver.zip` from the [latest release](https://github.com/benbenbang/Brooklyn/releases/latest)
2. Unzip it and double click **Brooklyn.saver**
3. Choose whether to install it for you only or for all users

Then pick it in **System Settings** > **Wallpaper** > **Screen Saver**.

> [!IMPORTANT]
> After installing or upgrading Brooklyn, **quit System Settings (⌘Q) and reopen it** before you open Brooklyn's `Options…`. If System Settings was open during the install, it keeps the old copy loaded and the Options sheet may not appear.

### Build from source :hammer:

Requires Xcode 16.3 or later.

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

A local build is only ad-hoc signed, so macOS asks for approval: see [Troubleshooting](#troubleshooting-).

## Uninstallation 🗑️

* **Homebrew:** `brew uninstall --cask benbenbang/forge/brooklyn`
* **Manual:** right-click Brooklyn in **System Settings** > **Wallpaper** > **Screen Saver** and select `Delete "Brooklyn"`, or delete `Brooklyn.saver` from `~/Library/Screen Savers` or `/Library/Screen Savers`

## Compatibility 🔧

Requires macOS Sonoma (14) or later, on Apple silicon or Intel. For older macOS versions, use the original [2.1.0 release](https://github.com/pedrommcarrasco/Brooklyn/releases/tag/2.1.0).

## Troubleshooting 🤕

**macOS says it can't verify the developer** (local builds or CI artifacts, which are not notarized):

1. Open **System Settings** > **Privacy & Security**
2. Scroll to **Security** and select `Open Anyway` next to Brooklyn, then confirm with your password

If that does not help, remove the quarantine flag:

```shell
xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

**`Options…` does nothing (macOS 26+):** System Settings sometimes drops the Options sheet of third-party screen savers. Brooklyn still opens its sheet, but System Settings never shows it. It happens most often after Brooklyn was installed or upgraded while System Settings was open, or after going back and forth between Wallpaper and Screen Saver.

1. Quit System Settings completely with ⌘Q (closing the window is not enough)
2. Reopen it and go to **Wallpaper** > **Screen Saver**
3. Select Brooklyn and click `Options…` once

If it still does not open, restart your Mac and try again.

**Changes in Options do not show up:** quit System Settings and start the screen saver again.

**Reporting a bug:** Brooklyn logs to the unified log. Include the output of:

```shell
log show --last 30m --info --predicate 'subsystem == "oedrommcarrasco.brooklyn"'
```

## Contributing 🙌

Ideas and bug reports are welcome as [issues](https://github.com/benbenbang/Brooklyn/issues), and fixes as [pull requests](https://github.com/benbenbang/Brooklyn/pulls). See [CONTRIBUTING](.github/CONTRIBUTING.md).

## Credits ❤️

Brooklyn was created by [Pedro Carrasco](https://github.com/pedrommcarrasco). If you enjoy it, consider [sponsoring him](https://github.com/sponsors/pedrommcarrasco).

## License ⛔

Available under the MIT license, see [LICENSE](LICENSE). The logo and the original animations are Apple's property.
