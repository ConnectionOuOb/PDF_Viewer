# PDF Viewer

A Flutter web app that displays textbook PDFs, related course links, and a cover page.

以 Flutter 製作的網頁應用，用來閱讀教材 PDF、開啟相關課程連結，並顯示封面頁。

繁體中文文件請見 [README.zh-TW.md](README.zh-TW.md)。

## Demo

- [ebook](https://connectionouob.github.io/ebook/)

## Branches

- `main` is the production PDF viewer. It opens eight textbook PDFs with Syncfusion Flutter PDF Viewer.
- `dev` is a separate preview implementation. It shows converted page images, more textbooks, and an embedded Tea Hexagram view.

These two branches are different apps. Do not merge them into one viewer unless you intend to replace the production PDF flow.

## Features

- Drawer navigation for the cover, links, and eight textbooks
- PDF zoom, pan, page jump, previous/next controls, and keyboard arrows
- Zoom stays between 1x and 5x
- Light and dark themes that follow the system setting
- Locally hosted PDF.js 2.11.338 files used by the web viewer

## Download

```bash
git clone https://github.com/ConnectionOuOb/PDF_Viewer.git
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

Vendored PDF.js files in `web/pdfjs/` remain under the Apache License 2.0. See `web/pdfjs/LICENSE`.
