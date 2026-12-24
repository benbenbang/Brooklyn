[English](../../README.md) | **한국어** | [繁體中文](../zh-Hant/README_zh-Hant.md) | [日本語](../ja/README_ja.md) | [Français](../fr/README_fr.md)

![Brooklyn](../../Design/logo.jpg)

> Brooklyn Academy of Music의 Howard Gilman Opera House에서 열린 **[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)** (2018년 10월 30일)에서 선보인 애니메이션을 바탕으로 한 화면 보호기입니다.
>
> 원작자는 [Pedro Carrasco](https://github.com/pedrommcarrasco)입니다. 이 포크는 최신 macOS에서도 작동하도록 유지합니다.

<p align="center">
    <img src="../../Design/showcase.gif" alt="Brooklyn showcase"/>
</p>

[![Build](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml/badge.svg)](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/benbenbang/Brooklyn)](https://github.com/benbenbang/Brooklyn/releases/latest) [![License](https://img.shields.io/github/license/benbenbang/Brooklyn)](../../LICENSE)

## 이 포크에 대해 🍴

[원본 프로젝트](https://github.com/pedrommcarrasco/Brooklyn)는 2.1.0(2020년)에서 멈췄고, macOS Sonoma 이후 버전에서는 제대로 작동하지 않습니다. 이 포크는 그 문제를 고쳤습니다.

| 영역 | 변경 사항 |
|---|---|
| macOS 14+ | 화면 보호기가 멈추고 약 2초 뒤에 `legacyScreenSaver` 호스트를 종료합니다. 그래서 동영상이 백그라운드에서 계속 재생되지 않고, 바뀐 설정은 다음 실행부터 적용됩니다. macOS 26+에서는 그 뒤 대기 상태의 대체 호스트가 시작되며, CPU를 사용하지 않습니다 |
| 미리보기 및 잠금 화면 | macOS가 화면 크기를 바꿀 때(시스템 설정 미리보기, 잠금 화면)에도 동영상이 가운데에 유지됩니다 |
| 재생 | 각 디스플레이와 시스템 설정 미리보기가 서로의 동영상을 다시 대기열에 넣지 않습니다. 이 문제로 메모리 사용량이 끝없이 늘어났습니다 |
| 빌드 | Universal(Apple silicon + Intel), 최소 지원 버전 macOS 14, Swift 라이브러리 미포함 |
| 배포 | Developer ID로 서명하고 Apple의 공증을 받았으므로, Gatekeeper가 경고 없이 엽니다 |
| 설치 | [`benbenbang/forge`](https://github.com/benbenbang/homebrew-forge) tap의 Homebrew cask |

## 기능 ✅

* 인터넷 연결이 필요하지 않음
* 라이트 및 다크 테마
* 보고 싶은 애니메이션 선택
* 각 애니메이션을 원하는 횟수만큼 반복
* 애니메이션을 무작위 순서로 재생

<p align="center">
    <img src="../../Design/preferenceMenu.png" alt="Brooklyn options"/>
</p>

## 설치 📦

### Homebrew 🍺

```shell
brew tap benbenbang/forge
brew install --cask benbenbang/forge/brooklyn
```

Homebrew 공식 tap의 예전 cask가 아직 설치되어 있다면, 먼저 `brew uninstall --cask brooklyn`으로 제거하세요.

### 수동 :hand:

1. [최신 릴리스](https://github.com/benbenbang/Brooklyn/releases/latest)에서 `Brooklyn.saver.zip`을 다운로드합니다
2. 압축을 풀고 **Brooklyn.saver**를 더블 클릭합니다
3. 나만 사용할지, 이 컴퓨터의 모든 사용자가 사용할지 선택합니다

그런 다음 **시스템 설정** > **배경화면** > **화면 보호기**에서 선택하세요.

> [!IMPORTANT]
> Brooklyn을 설치하거나 업그레이드한 뒤에는, Brooklyn의 `옵션…`을 열기 전에 **시스템 설정을 종료(⌘Q)했다가 다시 여세요**. 설치하는 동안 시스템 설정이 열려 있었다면 예전 버전이 그대로 로드되어 있어서, 옵션 시트가 나타나지 않을 수 있습니다.

### 소스에서 빌드 :hammer:

Xcode 16.3 이상이 필요합니다.

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

로컬 빌드는 ad-hoc 서명만 되어 있으므로 macOS가 승인을 요청합니다. [문제 해결](#문제-해결-)을 참고하세요.

## 제거 🗑️

* **Homebrew:** `brew uninstall --cask benbenbang/forge/brooklyn`
* **수동:** **시스템 설정** > **배경화면** > **화면 보호기**에서 Brooklyn을 오른쪽 클릭하고 `"Brooklyn" 삭제`(Delete "Brooklyn")를 선택합니다. 또는 `~/Library/Screen Savers`나 `/Library/Screen Savers`에서 `Brooklyn.saver`를 삭제합니다

## 호환성 🔧

Apple silicon 또는 Intel 기반의 macOS Sonoma(14) 이상이 필요합니다. 이전 버전의 macOS에서는 원본 [2.1.0 릴리스](https://github.com/pedrommcarrasco/Brooklyn/releases/tag/2.1.0)를 사용하세요.

## 문제 해결 🤕

**macOS에서 개발자를 확인할 수 없다고 표시되는 경우** (공증을 받지 않은 로컬 빌드나 CI 아티팩트):

1. **시스템 설정** > **개인정보 보호 및 보안**을 엽니다
2. **보안** 항목까지 스크롤하여 Brooklyn 옆의 `그래도 열기`를 선택하고, 암호를 입력해 확인합니다

그래도 해결되지 않으면 격리(quarantine) 속성을 제거하세요.

```shell
xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

**`옵션…`을 눌러도 아무 반응이 없는 경우 (macOS 26+):** 시스템 설정이 타사 화면 보호기의 옵션 시트를 표시하지 않을 때가 있습니다. Brooklyn은 시트를 열지만, 시스템 설정이 이를 보여 주지 않는 것입니다. 시스템 설정이 열려 있는 동안 Brooklyn을 설치하거나 업그레이드했을 때, 또는 배경화면과 화면 보호기 사이를 여러 번 오갔을 때 가장 자주 발생합니다.

1. ⌘Q로 시스템 설정을 완전히 종료합니다 (창을 닫는 것만으로는 부족합니다)
2. 다시 열고 **배경화면** > **화면 보호기**로 이동합니다
3. Brooklyn을 선택하고 `옵션…`을 한 번 클릭합니다

그래도 열리지 않으면 Mac을 재시동한 뒤 다시 시도하세요.

**옵션에서 바꾼 내용이 반영되지 않는 경우:** 시스템 설정을 종료하고 화면 보호기를 다시 시작하세요.

**버그 신고:** Brooklyn은 통합 로그에 기록을 남깁니다. 다음 명령의 출력을 함께 첨부해 주세요.

```shell
log show --last 30m --info --predicate 'subsystem == "oedrommcarrasco.brooklyn"'
```

## 기여하기 🙌

아이디어와 버그 신고는 [이슈](https://github.com/benbenbang/Brooklyn/issues)로, 수정 사항은 [풀 리퀘스트](https://github.com/benbenbang/Brooklyn/pulls)로 보내 주세요. [CONTRIBUTING](../../.github/CONTRIBUTING.md)을 참고하세요.

## 크레딧 ❤️

Brooklyn은 [Pedro Carrasco](https://github.com/pedrommcarrasco)가 만들었습니다. 마음에 드신다면 [그를 후원](https://github.com/sponsors/pedrommcarrasco)해 주세요.

## 라이선스 ⛔

MIT 라이선스로 제공됩니다. [LICENSE](../../LICENSE)를 참고하세요. 로고와 원본 애니메이션은 Apple의 자산입니다.
