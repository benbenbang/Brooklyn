[English](../../README.md) | [한국어](../ko/README_ko.md) | **繁體中文** | [日本語](../ja/README_ja.md) | [Français](../fr/README_fr.md)

![Brooklyn](../../Design/logo.jpg)

> 這款螢幕保護程式的動畫，來自 2018 年 10 月 30 日在 Brooklyn Academy of Music 的 Howard Gilman Opera House 舉行的 **[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)**。
>
> 原作者為 [Pedro Carrasco](https://github.com/pedrommcarrasco)。這個分支讓它能在目前的 macOS 上繼續運作。

<p align="center">
    <img src="../../Design/showcase.gif" alt="Brooklyn showcase"/>
</p>

[![Build](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml/badge.svg)](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/benbenbang/Brooklyn)](https://github.com/benbenbang/Brooklyn/releases/latest) [![License](https://img.shields.io/github/license/benbenbang/Brooklyn)](../../LICENSE)

## 關於這個分支 🍴

[原始專案](https://github.com/pedrommcarrasco/Brooklyn)停在 2.1.0 版（2020 年），在 macOS Sonoma 及更新版本上已無法正常運作。這個分支修正了這些問題：

| 項目 | 變更 |
|---|---|
| macOS 14+ | 螢幕保護程式停止約 2 秒後，會結束 `legacyScreenSaver` 主程式，影片就不會在背景繼續播放，新的偏好設定也會在下次啟動時生效。macOS 26+ 之後會啟動一個閒置的替代主程式，不會佔用 CPU |
| 預覽與鎖定畫面 | macOS 調整畫面大小時（系統設定的縮圖、鎖定畫面），影片仍會置中 |
| 播放 | 各個顯示器與系統設定的預覽不再互相把對方的影片重新加入佇列，這個問題曾讓記憶體用量無限增加 |
| 建置 | Universal（Apple silicon + Intel），部署目標為 macOS 14，不內含 Swift 函式庫 |
| 發佈 | 以 Developer ID 簽署並經過 Apple 公證，Gatekeeper 開啟時不會出現警告 |
| 安裝 | 來自 [`benbenbang/forge`](https://github.com/benbenbang/homebrew-forge) tap 的 Homebrew cask |

## 功能 ✅

* 不需要網路連線
* 淺色與深色主題
* 選擇想看的動畫
* 每段動畫可重複播放任意次數
* 以隨機順序播放動畫

<p align="center">
    <img src="../../Design/preferenceMenu.png" alt="Brooklyn options"/>
</p>

## 安裝 📦

### Homebrew 🍺

```shell
brew tap benbenbang/forge
brew install --cask benbenbang/forge/brooklyn
```

如果你還裝著 Homebrew 官方 tap 的舊版 cask，請先用 `brew uninstall --cask brooklyn` 移除。

### 手動安裝 :hand:

1. 從[最新版本](https://github.com/benbenbang/Brooklyn/releases/latest)下載 `Brooklyn.saver.zip`
2. 解壓縮後，按兩下 **Brooklyn.saver**
3. 選擇只為自己安裝，或為這台電腦的所有使用者安裝

接著到 **系統設定** > **背景圖片** > **螢幕保護程式** 選擇它。

> [!IMPORTANT]
> 安裝或升級 Brooklyn 後，請先 **結束系統設定（⌘Q）再重新開啟**，再打開 Brooklyn 的 `選項⋯`。如果安裝時系統設定是開著的，它會繼續載入舊版，選項面板可能不會出現。

### 從原始碼建置 :hammer:

需要 Xcode 16.3 或更新版本。

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

本機建置只有 ad-hoc 簽署，所以 macOS 會要求你核准：請參閱[疑難排解](#疑難排解-)。

## 解除安裝 🗑️

* **Homebrew：** `brew uninstall --cask benbenbang/forge/brooklyn`
* **手動：** 在 **系統設定** > **背景圖片** > **螢幕保護程式** 中，在 Brooklyn 上按右鍵並選擇 `刪除「Brooklyn」`（Delete "Brooklyn"），或從 `~/Library/Screen Savers` 或 `/Library/Screen Savers` 刪除 `Brooklyn.saver`

## 相容性 🔧

需要 macOS Sonoma（14）或更新版本，支援 Apple silicon 與 Intel。較舊的 macOS 版本請使用原始的 [2.1.0 版本](https://github.com/pedrommcarrasco/Brooklyn/releases/tag/2.1.0)。

## 疑難排解 🤕

**macOS 顯示無法驗證開發者**（未經公證的本機建置或 CI 產出檔案）：

1. 打開 **系統設定** > **隱私權與安全性**
2. 捲動到 **安全性**，在 Brooklyn 旁選擇 `強制打開`，再輸入密碼確認

如果還是不行，請移除隔離（quarantine）標記：

```shell
xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

**按下 `選項⋯` 沒有反應（macOS 26+）：** 系統設定有時會漏掉第三方螢幕保護程式的選項面板。Brooklyn 其實已經開啟面板，只是系統設定沒有顯示出來。最常發生在系統設定開著時安裝或升級了 Brooklyn，或是在背景圖片與螢幕保護程式之間來回切換之後。

1. 用 ⌘Q 完全結束系統設定（只關閉視窗是不夠的）
2. 重新開啟，前往 **背景圖片** > **螢幕保護程式**
3. 選擇 Brooklyn，按一次 `選項⋯`

如果還是打不開，請重新啟動 Mac 後再試一次。

**選項中的變更沒有生效：** 結束系統設定，再重新啟動螢幕保護程式。

**回報錯誤：** Brooklyn 會寫入統一記錄（unified log）。請附上以下指令的輸出：

```shell
log show --last 30m --info --predicate 'subsystem == "oedrommcarrasco.brooklyn"'
```

## 參與貢獻 🙌

歡迎透過 [issues](https://github.com/benbenbang/Brooklyn/issues) 提出想法與回報錯誤，也歡迎用 [pull requests](https://github.com/benbenbang/Brooklyn/pulls) 提交修正。請參閱 [CONTRIBUTING](../../.github/CONTRIBUTING.md)。

## 致謝 ❤️

Brooklyn 由 [Pedro Carrasco](https://github.com/pedrommcarrasco) 製作。如果你喜歡它，歡迎[贊助他](https://github.com/sponsors/pedrommcarrasco)。

## 授權 ⛔

以 MIT 授權條款釋出，請參閱 [LICENSE](../../LICENSE)。標誌與原始動畫為 Apple 所有。
