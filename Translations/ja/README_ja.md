[English](../../README.md) | [한국어](../ko/README_ko.md) | [繁體中文](../zh-Hant/README_zh-Hant.md) | **日本語** | [Français](../fr/README_fr.md)

![Brooklyn](../../Design/logo.jpg)

> Brooklyn Academy of Music の Howard Gilman Opera House で行われた **[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)**（2018年10月30日）で披露されたアニメーションをもとにしたスクリーンセーバです。
>
> オリジナルの作者は [Pedro Carrasco](https://github.com/pedrommcarrasco) です。このフォークは、最新の macOS でも動作するように保守しています。

<p align="center">
    <img src="../../Design/showcase.gif" alt="Brooklyn showcase"/>
</p>

[![Build](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml/badge.svg)](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/benbenbang/Brooklyn)](https://github.com/benbenbang/Brooklyn/releases/latest) [![License](https://img.shields.io/github/license/benbenbang/Brooklyn)](../../LICENSE)

## このフォークについて 🍴

[オリジナルのプロジェクト](https://github.com/pedrommcarrasco/Brooklyn)は 2.1.0（2020年）で止まっており、macOS Sonoma 以降では正しく動作しません。このフォークではそれを修正しています。

| 項目 | 変更内容 |
|---|---|
| macOS 14+ | スクリーンセーバが止まってから約2秒後に `legacyScreenSaver` ホストを終了します。そのため動画がバックグラウンドで再生され続けることはなく、新しい設定は次回から反映されます。macOS 26+ ではその後、待機状態の代わりのホストが起動しますが、CPU は使用しません |
| プレビューとロック画面 | macOS が表示サイズを変更しても（システム設定のサムネール、ロック画面）、動画は中央に表示されたままです |
| 再生 | 各ディスプレイとシステム設定のプレビューが、互いの動画を再びキューに入れることがなくなりました。この問題でメモリ使用量が際限なく増えていました |
| ビルド | Universal（Apple silicon + Intel）、デプロイメントターゲットは macOS 14、Swift ライブラリは同梱しません |
| 配布 | Developer ID で署名し、Apple の公証を受けているため、Gatekeeper は警告なしで開きます |
| インストール | [`benbenbang/forge`](https://github.com/benbenbang/homebrew-forge) tap の Homebrew cask |

## 機能 ✅

* インターネット接続は不要
* ライトテーマとダークテーマ
* 表示するアニメーションを選択
* 各アニメーションを好きな回数だけ繰り返し再生
* アニメーションをランダムな順番で再生

<p align="center">
    <img src="../../Design/preferenceMenu.png" alt="Brooklyn options"/>
</p>

## インストール 📦

### Homebrew 🍺

```shell
brew tap benbenbang/forge
brew install --cask benbenbang/forge/brooklyn
```

Homebrew 公式 tap の古い cask が残っている場合は、先に `brew uninstall --cask brooklyn` で削除してください。

### 手動 :hand:

1. [最新リリース](https://github.com/benbenbang/Brooklyn/releases/latest)から `Brooklyn.saver.zip` をダウンロードします
2. 解凍して **Brooklyn.saver** をダブルクリックします
3. 自分だけにインストールするか、このコンピュータのすべてのユーザにインストールするかを選びます

その後、**システム設定** > **壁紙** > **スクリーンセーバ** で選択します。

> [!IMPORTANT]
> Brooklyn をインストールまたはアップグレードした後は、Brooklyn の `オプション…` を開く前に **システム設定を終了（⌘Q）してから開き直してください**。インストール中にシステム設定が開いていた場合、古いコピーが読み込まれたままになり、オプションのシートが表示されないことがあります。

### ソースからビルド :hammer:

Xcode 16.3 以降が必要です。

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

ローカルビルドは ad-hoc 署名のみのため、macOS が許可を求めます。[トラブルシューティング](#トラブルシューティング-)を参照してください。

## アンインストール 🗑️

* **Homebrew:** `brew uninstall --cask benbenbang/forge/brooklyn`
* **手動:** **システム設定** > **壁紙** > **スクリーンセーバ** で Brooklyn を右クリックし、`"Brooklyn"を削除`（Delete "Brooklyn"）を選択します。または `~/Library/Screen Savers` か `/Library/Screen Savers` から `Brooklyn.saver` を削除します

## 互換性 🔧

macOS Sonoma（14）以降が必要です。Apple silicon と Intel に対応しています。それより古い macOS では、オリジナルの [2.1.0 リリース](https://github.com/pedrommcarrasco/Brooklyn/releases/tag/2.1.0)を使用してください。

## トラブルシューティング 🤕

**macOS で「開発元を検証できません」と表示される場合**（公証を受けていないローカルビルドや CI の成果物）:

1. **システム設定** > **プライバシーとセキュリティ** を開きます
2. **セキュリティ** までスクロールし、Brooklyn の横にある `このまま開く` を選択して、パスワードで確定します

それでも解決しない場合は、隔離（quarantine）属性を削除します。

```shell
xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

**`オプション…` を押しても何も起きない場合（macOS 26+）:** システム設定は、他社製スクリーンセーバのオプションのシートを表示しないことがあります。Brooklyn はシートを開いていますが、システム設定がそれを表示しません。システム設定を開いたまま Brooklyn をインストールまたはアップグレードした後や、壁紙とスクリーンセーバの間を行き来した後によく起こります。

1. ⌘Q でシステム設定を完全に終了します（ウインドウを閉じるだけでは不十分です）
2. 開き直して **壁紙** > **スクリーンセーバ** に移動します
3. Brooklyn を選択し、`オプション…` を1回クリックします

それでも開かない場合は、Mac を再起動してからもう一度試してください。

**オプションの変更が反映されない場合:** システム設定を終了し、スクリーンセーバをもう一度起動してください。

**バグの報告:** Brooklyn は統合ログに記録します。次のコマンドの出力を添えてください。

```shell
log show --last 30m --info --predicate 'subsystem == "oedrommcarrasco.brooklyn"'
```

## コントリビュート 🙌

アイデアやバグ報告は [issues](https://github.com/benbenbang/Brooklyn/issues) へ、修正は [pull requests](https://github.com/benbenbang/Brooklyn/pulls) へお寄せください。[CONTRIBUTING](../../.github/CONTRIBUTING.md) も参照してください。

## クレジット ❤️

Brooklyn は [Pedro Carrasco](https://github.com/pedrommcarrasco) が作成しました。気に入ったら、[彼へのスポンサー](https://github.com/sponsors/pedrommcarrasco)をご検討ください。

## ライセンス ⛔

MIT ライセンスで提供しています。[LICENSE](../../LICENSE) を参照してください。ロゴとオリジナルのアニメーションは Apple の所有物です。
