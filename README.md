# Google Workspace CLI × Claude AI 自動化套件

用 Claude AI 直接操控 Google Drive、Gmail、Calendar、Docs，並支援 YouTube 影片逐字稿轉結構化筆記自動存入 Google Doc。

## 功能展示

| 功能 | 指令範例 |
|------|----------|
| 讀取最新 Gmail | `幫我看最新 10 封 Gmail` |
| 自動寄信 | `幫我寄信給 xxx@gmail.com，主旨：520快樂，內容：...` |
| 建立 Google 日曆事件 | `在 Google Calendar 上幫我設定 6/9–6/16 要去大阪` |
| YouTube 逐字稿 → Google Doc | 貼上 YouTube 連結，自動轉成筆記存進 Docs |
| Whisper 語音轉文字 | 沒有字幕的影片也能轉錄（支援中文） |

## 技術架構

```
Claude (AI 助手)
    │
    ├── gws CLI (Google Workspace CLI v0.22.5)
    │       ├── Gmail API
    │       ├── Google Drive API
    │       ├── Google Calendar API
    │       └── Google Docs API
    │
    ├── youtube-transcript-api  ← 有字幕影片
    │
    └── OpenAI Whisper (small model)  ← 無字幕影片
            └── yt-dlp + ffmpeg + Node.js
```

## 安裝方式

> 需要：macOS ARM64（Apple Silicon）、sudo 權限、Google Cloud Platform 帳號

```bash
git clone https://github.com/YOUR_USERNAME/gws-portfolio.git
cd gws-portfolio
chmod +x setup.sh
./setup.sh
```

安裝完成後依照提示執行：
```bash
gws auth setup   # 設定 OAuth（第一次需要）
gws auth login   # 登入 Google 帳號
```

詳細 GCP 設定步驟請見 [SETUP_GCP.md](SETUP_GCP.md)（TODO）。

## 注意事項（安全性）

- `~/.config/gws/client_secret.json` — **絕對不可上傳 GitHub**
- `~/.config/gws/tokens/` — **絕對不可上傳 GitHub**
- `.gitignore` 已設定排除上述檔案

## 依賴工具版本

| 工具 | 版本 |
|------|------|
| gws | 0.22.5 |
| Python (pyenv) | 3.12.13 |
| OpenAI Whisper | latest |
| yt-dlp | latest |
| ffmpeg | latest |
| Node.js | 20.18.0 |

## 作者

Made with Claude Code × Google Workspace CLI
