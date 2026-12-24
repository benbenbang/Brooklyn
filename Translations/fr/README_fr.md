[English](../../README.md) | [한국어](../ko/README_ko.md) | [繁體中文](../zh-Hant/README_zh-Hant.md) | [日本語](../ja/README_ja.md) | **Français**

![Brooklyn](../../Design/logo.jpg)

> Économiseur d'écran inspiré des animations présentées lors de l'**[Apple Special Event](https://www.youtube.com/watch?v=bfHEnw6Rm-4)** (30 octobre 2018) au Howard Gilman Opera House de la Brooklyn Academy of Music.
>
> Créé à l'origine par [Pedro Carrasco](https://github.com/pedrommcarrasco). Ce fork le maintient en état de marche sur les versions actuelles de macOS.

<p align="center">
    <img src="../../Design/showcase.gif" alt="Brooklyn showcase"/>
</p>

[![Build](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml/badge.svg)](https://github.com/benbenbang/Brooklyn/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/benbenbang/Brooklyn)](https://github.com/benbenbang/Brooklyn/releases/latest) [![License](https://img.shields.io/github/license/benbenbang/Brooklyn)](../../LICENSE)

## À propos de ce fork 🍴

Le [projet d'origine](https://github.com/pedrommcarrasco/Brooklyn) s'est arrêté à la version 2.1.0 (2020), qui ne fonctionne plus correctement à partir de macOS Sonoma. Ce fork corrige cela :

| Domaine | Modification |
|---|---|
| macOS 14+ | Quitte l'hôte `legacyScreenSaver` environ 2 secondes après l'arrêt de l'économiseur d'écran : la vidéo ne continue donc pas en arrière-plan et les nouvelles préférences s'appliquent la fois suivante. Sous macOS 26+, un hôte de remplacement inactif démarre ensuite, sans utiliser le processeur |
| Aperçu et écran verrouillé | La vidéo reste centrée quand macOS redimensionne la vue (miniature de Réglages Système, écran verrouillé) |
| Lecture | Les écrans et l'aperçu de Réglages Système ne remettent plus en file d'attente les vidéos les uns des autres, ce qui faisait augmenter la mémoire sans limite |
| Compilation | Universelle (Apple silicon + Intel), cible de déploiement macOS 14, sans bibliothèques Swift intégrées |
| Distribution | Signé avec un Developer ID et notarié par Apple : Gatekeeper l'ouvre sans avertissement |
| Installation | Cask Homebrew du tap [`benbenbang/forge`](https://github.com/benbenbang/homebrew-forge) |

## Fonctionnalités ✅

* Aucune connexion Internet requise
* Thème clair et sombre
* Choix des animations à afficher
* Répétition de chaque animation autant de fois que vous le souhaitez
* Lecture des animations dans un ordre aléatoire

<p align="center">
    <img src="../../Design/preferenceMenu.png" alt="Brooklyn options"/>
</p>

## Installation 📦

### Homebrew 🍺

```shell
brew tap benbenbang/forge
brew install --cask benbenbang/forge/brooklyn
```

Si l'ancien cask du tap officiel de Homebrew est encore installé, supprimez-le d'abord avec `brew uninstall --cask brooklyn`.

### Manuelle :hand:

1. Téléchargez `Brooklyn.saver.zip` depuis la [dernière version](https://github.com/benbenbang/Brooklyn/releases/latest)
2. Décompressez-le et double-cliquez sur **Brooklyn.saver**
3. Choisissez de l'installer pour vous seul ou pour tous les utilisateurs

Sélectionnez-le ensuite dans **Réglages Système** > **Fond d'écran** > **Économiseur d'écran**.

> [!IMPORTANT]
> Après avoir installé ou mis à jour Brooklyn, **quittez Réglages Système (⌘Q) et rouvrez-le** avant d'ouvrir les `Options…` de Brooklyn. Si Réglages Système était ouvert pendant l'installation, il garde l'ancienne copie en mémoire et la fenêtre des options peut ne pas s'afficher.

### Compiler depuis les sources :hammer:

Nécessite Xcode 16.3 ou une version ultérieure.

```shell
xcodebuild -project Brooklyn.xcodeproj -scheme Brooklyn -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build
open build/Build/Products/Release/Brooklyn.saver
```

Une compilation locale n'a qu'une signature ad hoc, donc macOS demande votre autorisation : consultez la section [Dépannage](#dépannage-).

## Désinstallation 🗑️

* **Homebrew :** `brew uninstall --cask benbenbang/forge/brooklyn`
* **Manuelle :** faites un clic droit sur Brooklyn dans **Réglages Système** > **Fond d'écran** > **Économiseur d'écran** et choisissez `Supprimer « Brooklyn »` (Delete "Brooklyn"), ou supprimez `Brooklyn.saver` de `~/Library/Screen Savers` ou de `/Library/Screen Savers`

## Compatibilité 🔧

Nécessite macOS Sonoma (14) ou une version ultérieure, sur Apple silicon ou Intel. Pour les versions plus anciennes de macOS, utilisez la [version 2.1.0](https://github.com/pedrommcarrasco/Brooklyn/releases/tag/2.1.0) d'origine.

## Dépannage 🤕

**macOS indique qu'il ne peut pas vérifier le développeur** (compilations locales ou artefacts de CI, qui ne sont pas notariés) :

1. Ouvrez **Réglages Système** > **Confidentialité et sécurité**
2. Faites défiler jusqu'à **Sécurité**, choisissez `Ouvrir quand même` à côté de Brooklyn, puis confirmez avec votre mot de passe

Si cela ne suffit pas, supprimez l'attribut de quarantaine :

```shell
xattr -d com.apple.quarantine ~/"Library/Screen Savers/Brooklyn.saver"
```

**`Options…` ne fait rien (macOS 26+) :** Réglages Système perd parfois la fenêtre des options des économiseurs d'écran tiers. Brooklyn ouvre bien sa fenêtre, mais Réglages Système ne l'affiche jamais. Cela arrive surtout quand Brooklyn a été installé ou mis à jour pendant que Réglages Système était ouvert, ou après des allers-retours entre Fond d'écran et Économiseur d'écran.

1. Quittez complètement Réglages Système avec ⌘Q (fermer la fenêtre ne suffit pas)
2. Rouvrez-le et allez dans **Fond d'écran** > **Économiseur d'écran**
3. Sélectionnez Brooklyn et cliquez une seule fois sur `Options…`

Si la fenêtre ne s'ouvre toujours pas, redémarrez votre Mac et réessayez.

**Les modifications faites dans les options ne s'appliquent pas :** quittez Réglages Système et relancez l'économiseur d'écran.

**Signaler un bug :** Brooklyn écrit dans le journal unifié de macOS. Joignez la sortie de cette commande :

```shell
log show --last 30m --info --predicate 'subsystem == "oedrommcarrasco.brooklyn"'
```

## Contribuer 🙌

Les idées et les signalements de bugs sont les bienvenus sous forme d'[issues](https://github.com/benbenbang/Brooklyn/issues), et les correctifs sous forme de [pull requests](https://github.com/benbenbang/Brooklyn/pulls). Consultez [CONTRIBUTING](../../.github/CONTRIBUTING.md).

## Remerciements ❤️

Brooklyn a été créé par [Pedro Carrasco](https://github.com/pedrommcarrasco). Si Brooklyn vous plaît, vous pouvez [soutenir Pedro](https://github.com/sponsors/pedrommcarrasco).

## Licence ⛔

Disponible sous licence MIT, voir [LICENSE](../../LICENSE). Le logo et les animations d'origine sont la propriété d'Apple.
