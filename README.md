# PDF Viewer

A Flutter web app that displays textbook PDFs, related course links, and a cover page.

以 Flutter 製作的網頁應用，用來閱讀教材 PDF、開啟相關課程連結，並顯示封面頁。

## Demo

- [ebook](https://connectionouob.github.io/ebook/)

## Features / 功能

- Drawer navigation for the cover, links, and eight textbooks  
  以側欄切換封面、連結與八本教材
- PDF zoom and page jump controls  
  PDF 縮放與跳頁
- Light and dark themes that follow the system setting  
  淺色與深色主題會跟隨系統設定

## Download / 下載

```bash
git clone https://github.com/ConnectionOuOb/PDF_Viewer.git
cd PDF_Viewer
```

## Build / 建置

```bash
flutter pub get
flutter build web --base-href "/ebook/"
```

The production branch is `main`. The preview branch is `dev`.

正式環境分支為 `main`，預覽分支為 `dev`。

## License / 授權

This repository currently has no LICENSE file. All rights reserved unless a license is added later.

本儲存庫目前沒有 LICENSE 檔。在另行加入授權之前，保留所有權利。
