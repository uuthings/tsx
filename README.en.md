<p align="center">
  <img src="assets/app-icon.png" width="112" height="112" alt="TSX app icon">
</p>

<h1 align="center">TSX · Translate X</h1>

<p align="center">Translation, native to Mac. Select text, find clarity, keep working.</p>

<p align="center">
  <a href="README.md">简体中文</a> · English
</p>

**TSX 1.3.9 · A free, open-source translation app for Mac.** This repository brings together application source, documentation, feedback, and official installers.

[Releases](https://github.com/uuthings/tsx/releases) · [Usage guide](Docs/USAGE.md#english) · [Privacy and data](Docs/PRIVACY.md#english) · [Report an issue](https://github.com/uuthings/tsx/issues/new/choose)

## Translation that fits your workflow

- **One translation window**: typed input and selected text share the main window, with the source at the upper left. Restore the previous content after a shortcut replaces it.
- **Screenshot translation**: show translations near the selected screen region, switch languages, compare the original, copy or save images, and open the result in the main window for further editing.
- **Two-way editing**: edit either side, enable automatic translation when needed, switch languages, copy, and undo.
- **Apple local translation by default**: translate supported languages on your Mac once the necessary language resources are ready.
- **Your choice of service**: configure a translation API, compatible endpoint, or local model service.
- **At home on macOS**: menu bar access, customizable shortcuts, Chinese and English interfaces, and light, dark, and glass appearances.

See release notes for changes and known issues. Text selection depends on the source app exposing readable selected text.

## Requirements and services

- Requires **macOS 15 or later**. The universal installer includes Apple silicon and Intel architectures.
- Apple translation languages depend on system availability. Some languages require an initial online download.
- External services are configured by you and may require a separate API key, account, usage allowance, or payment. They receive the text submitted for translation.
- Whether a local model service works entirely offline depends on its actual configuration and behavior.

## Downloads and updates

Download **TSX-1.3.9-macOS-universal.dmg** from the [v1.3.9 release](https://github.com/uuthings/tsx/releases/tag/v1.3.9), open it, and drag TSX into Applications. Official installers are signed with Developer ID and notarized by Apple.

GitHub's automatic **Source code (zip / tar.gz)** archives contain the project source at that version. They are **not installable TSX applications**; download the installer attached to the release.

Choose Check for Updates in the app menu or Settings → About. Choose Manual Only to check on demand. By default the app checks every 24 hours and marks available updates. In automatic installation mode it downloads the update and installs it when you quit. Choose Restart Now to apply it immediately. Copy any source text and translations you want to keep before quitting to update. You can also choose **Watch → Custom → Releases** on GitHub.

[Product website](https://lumaxspace.com/products/tsx/) · [Release workflow](Docs/RELEASING.md)

## Feedback and project status

Use [Issues](https://github.com/uuthings/tsx/issues/new/choose) for bug reports and feature suggestions in Chinese or English. Search existing reports first and use examples without private information.

Official TSX releases will remain free of charge, with no paid features or subscription. Third-party services you configure may charge separately. The current development source is licensed under the [Apache License 2.0](LICENSE). This license applies to TSX's own code in releases after v1.3.12. Releases through v1.3.12 retain their [MIT License](https://github.com/uuthings/tsx/blob/v1.3.12/LICENSE). Third-party components retain their own licenses and notices.

## Development

The product name is **TSX**. Its Xcode project, scheme, Swift module, and source directory use `TranslateX`; tests use `TranslateXTests`. Stable application identities and legacy storage identifiers are documented in the [distribution notes](Docs/Distribution.md#应用身份与存储兼容).

TSX uses Swift 6, AppKit, and SwiftUI, with a Rust component for optional account-based services. Read the [build notes](Docs/BUILDING.md#english), [development conventions](AGENTS.md), [public repository rules](Docs/PUBLIC_REPOSITORY.md), and [third-party notices](THIRD_PARTY_NOTICES.md). The deployment target is macOS 15; Intel and minimum-OS hardware coverage remains limited. See the [validation record](Docs/Validation.md).

## Source and feedback

This repository contains buildable TSX source and retains subsequent public change history. The initial source snapshot matches the application code and build inputs of the existing release; repository preparation did not rebuild or replace its installer.

Issues for bug reports and suggestions are welcome. Pull requests are disabled; changes to this repository are made by maintainers. Use constructed examples and exclude real accounts, private screenshots, local paths, and credentials. See the [public repository policy](Docs/PUBLIC_REPOSITORY.md).
