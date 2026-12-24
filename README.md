**Brooklyn is not actively maintained, as it doesn’t generate income to justify the time investment. If you need a bug fixed, feel free to contact the author via email to discuss having it resolved for a fee.**

![](https://github.com/pedrommcarrasco/Brooklyn/blob/master/Design/logo.jpg?raw=true)

> Screen Saver by [Pedro Carrasco](https://twitter.com/pedrommcarrasco) based on the animations presented during **[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)** (October 30, 2018) from the Brooklyn Academy of Music, Howard Gilman Opera House.

<p align="center">
    <img src="https://github.com/pedrommcarrasco/Brooklyn/blob/master/Design/showcase.gif?raw=true" alt="Example"/>
</p>

![GitHub All Releases](https://img.shields.io/github/downloads/pedrommcarrasco/brooklyn/total.svg) [![Build Status](https://travis-ci.org/pedrommcarrasco/Brooklyn.svg?branch=master)](https://travis-ci.org/pedrommcarrasco/Brooklyn) ![GitHub contributors](https://img.shields.io/github/contributors/pedrommcarrasco/brooklyn.svg) [![apm](https://img.shields.io/apm/l/vim-mode.svg)](https://github.com/pedrommcarrasco/Brooklyn/blob/master/LICENSE)

## Features ✅

* Doesn't require internet connection
* Homebrew support
* Light & Dark theme
* Select which animations you want to see
* Loop each animation how many times you want
* Make the animations' order random

<p align="center">
    <img src="https://github.com/pedrommcarrasco/Brooklyn/blob/master/Design/preferenceMenu.png?raw=true" alt="Example"/>
</p>

## Installation 📦

Independently of how you install **Brooklyn**, please **quit System Settings** first.

Screen savers can be set programmatically with this Terminal command:

```shell
defaults -currentHost write com.apple.screensaver moduleDict -dict moduleName Brooklyn path "$HOME/Library/Screen Savers/Brooklyn.saver"
```

### Manual :hand:

1. Download the `Brooklyn.saver` artifact from the latest successful [Build workflow run](../../actions/workflows/build.yml) (needs a GitHub login), or build it yourself (see below)
2. Unzip it (the download holds `Brooklyn.saver.zip`, unzip that too) and open **Brooklyn.saver** (double click)
3. macOS warns that it can't verify the developer: press `Done`
4. Open `System Settings` > `Privacy & Security`
5. Scroll to `Security` and select `Open Anyway` next to Brooklyn, then confirm with your password
6. Open **Brooklyn.saver** again and choose to install it

### Build from source :hammer:

Requires Xcode 16.3 or later.

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

### Homebrew 🍺

The `brooklyn` cask only ever shipped the old 2.1.0 release, and Homebrew disabled it on 2026-10-12 because it does not pass the Gatekeeper check. Use the manual install above. If you still have the cask installed, remove it first with `brew uninstall --cask brooklyn`.

## Uninstallation 🗑️

### Manual :hand:

- Right-click on Brooklyn in System Settings > Screen Saver and select `Delete Brooklyn`, or
- Delete `Brooklyn.saver` either in `/Library/Screen Savers` or `/Users/USERNAME/Library/Screen Savers`. 

### Homebrew 🍺

1. Open terminal
2. Enter `brew uninstall --cask brooklyn`

## Compatibility 🔧

Requires macOS Sonoma (14) or later, on Apple silicon or Intel.

Since macOS Sonoma, the system host for third-party screen savers (`legacyScreenSaver`) keeps running after the screen saver ends. Brooklyn now quits that process about 2 seconds after the screen saver stops, so the video does not keep playing in the background and new preferences take effect next time.

## Troubleshooting 🤕

The Brooklyn screen saver can be blocked by the system as a malicious software. Sometimes clicking `Open Anyway` in `Privacy & Security` does not fix the issue.  

To bypass this quarantine made by apple, you can use this command in your terminal :

```shell
sudo xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

## Support Brooklyn ❤️

Hello there 👋

I’m Pedro, a Portuguese iOS Engineer since February 2017. I’m an avid OSS enthusiast and contributor - help by sharing, learn by what’s shared.

I've built and open-sourced multiple frameworks and applications, including **[Brooklyn](https://github.com/pedrommcarrasco/Brooklyn)** and **[CocoaHub](https://cocoahub.app)**.

I'm also a conference and meetup organizer, being part of **[SwiftAveiro](https://swiftaveiro.xyz)** and **[CocoaHeads Porto](https://www.meetup.com/CocoaHeads-Porto/)**.

If you enjoy my work and would like to help me continue it, please consider:
* https://github.com/users/pedrommcarrasco/sponsorship
* https://www.buymeacoffee.com/pedrommcarrasco
* https://www.paypal.me/pedrommcarrasco


## Contributing  🙌 

Feel free to contribute to this project by providing [ideas](https://github.com/pedrommcarrasco/Brooklyn/issues?q=is%3Aissue+is%3Aopen+sort%3Aupdated-desc) or opening [pull requests](https://github.com/pedrommcarrasco/Brooklyn/pulls?q=is%3Apr+is%3Aopen+sort%3Aupdated-desc) with new features or solving an existing issue.

## License ⛔

Brooklyn's available under the MIT license. See the [LICENSE](https://github.com/pedrommcarrasco/Brooklyn/blob/master/LICENSE) file for more information. Logo & original animations are Apple's property.
