# PDF Viewer

A Flutter web app that displays textbook pages, related course links, and an embedded Tea Hexagram view.

以 Flutter 製作的網頁應用，用來閱讀教材頁面、開啟相關課程連結，並嵌入喫茶易檢視。

繁體中文文件請見 [README.zh-TW.md](README.zh-TW.md)。

## Demo

- [ebook](https://connectionouob.github.io/ebook/)

## Branches

- `main` is the production PDF viewer. It opens eight textbook PDFs.
- `dev` is this preview implementation. It shows converted page images for 18 textbooks and embeds the Tea Hexagram view.

These two branches are different apps. Keep the image-based preview on `dev` and the PDF viewer on `main`.

## Features

- Drawer navigation for the cover, links, 18 textbooks, and Tea Hexagram
- Page jump, swipe, previous/next buttons, and keyboard arrows
- Pinch zoom and double-tap zoom between 1x and 5x
- Restores the last page when returning to a textbook
- Light and dark themes that follow the system setting

## Download

```bash
git clone -b dev https://github.com/ConnectionOuOb/PDF_Viewer.git
cd PDF_Viewer
```

## Build

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build web --base-href "/ebook/"
```

The production branch is `main`. The preview branch is `dev`.

## License

This repository currently has no LICENSE file. All rights reserved unless a license is added later.
