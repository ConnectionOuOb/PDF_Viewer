# PDF Viewer

以 Flutter 製作的網頁應用，用來閱讀教材 PDF、開啟相關課程連結，並顯示封面頁。

English documentation: [README.md](README.md).

## 展示

- [ebook](https://connectionouob.github.io/ebook/)

## 分支

- `main` 是正式環境的 PDF 檢視器，使用 Syncfusion Flutter PDF Viewer 開啟八本教材 PDF。
- `dev` 是另一套預覽實作，改以轉檔後的頁面圖片顯示更多教材，並嵌入喫茶易檢視。

這兩個分支是不同的應用。除非確定要取代正式環境的 PDF 流程，否則不要把它們合併成同一套檢視器。

## 功能

- 以側欄切換封面、連結與八本教材
- PDF 縮放、平移、跳頁、上下頁與方向鍵翻頁
- 縮放範圍維持在 1 倍到 5 倍
- 淺色與深色主題會跟隨系統設定
- 網頁檢視器使用本機代管的 PDF.js 2.11.338

## 下載

```bash
git clone https://github.com/ConnectionOuOb/PDF_Viewer.git
cd PDF_Viewer
```

## 建置

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build web --base-href "/ebook/"
```

正式環境分支為 `main`，預覽分支為 `dev`。

## 授權

本儲存庫目前沒有 LICENSE 檔。在另行加入授權之前，保留所有權利。

`web/pdfjs/` 內代管的 PDF.js 檔案仍適用 Apache License 2.0，詳見 `web/pdfjs/LICENSE`。
