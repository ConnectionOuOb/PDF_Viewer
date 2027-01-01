# PDF Viewer

以 Flutter 製作的網頁應用，用來閱讀教材頁面、開啟相關課程連結，並嵌入喫茶易檢視。

English documentation: [README.md](README.md).

## 展示

- [ebook](https://connectionouob.github.io/ebook/)

## 分支

- `main` 是正式環境的 PDF 檢視器，用來開啟八本教材 PDF。
- `dev` 是這套預覽實作，以轉檔後的頁面圖片顯示 18 本教材，並嵌入喫茶易檢視。

這兩個分支是不同的應用。請把圖片預覽留在 `dev`，把 PDF 檢視器留在 `main`。

## 功能

- 以側欄切換封面、連結、18 本教材與喫茶易
- 跳頁、滑動、上下頁按鈕與方向鍵翻頁
- 雙指縮放與雙擊縮放，範圍為 1 倍到 5 倍
- 回到同一本教材時會還原上次頁碼
- 淺色與深色主題會跟隨系統設定

## 下載

```bash
git clone -b dev https://github.com/ConnectionOuOb/PDF_Viewer.git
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
