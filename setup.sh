#!/usr/bin/env bash
# setup.sh — 一鍵安裝 Google Workspace CLI 全套工具 (macOS ARM64)
set -e

PYTHON_VERSION="3.12.13"
GWS_VERSION="0.22.5"
NODE_VERSION="20.18.0"

echo "===> [1/6] 安裝 pyenv"
if ! command -v pyenv &>/dev/null; then
  curl https://pyenv.run | bash
fi

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

echo "===> [2/6] 安裝 Python $PYTHON_VERSION"
pyenv install -s "$PYTHON_VERSION"
pyenv global "$PYTHON_VERSION"
PYTHON="$(pyenv which python3)"

echo "===> [3/6] 設定 CLOUDSDK_PYTHON（寫入 ~/.zshenv）"
if ! grep -q "CLOUDSDK_PYTHON" ~/.zshenv 2>/dev/null; then
  echo "export CLOUDSDK_PYTHON=\"$PYTHON\"" >> ~/.zshenv
fi

echo "===> [4/6] 安裝 Python 套件 (whisper / yt-dlp / youtube-transcript-api)"
"$PYTHON" -m pip install --upgrade pip --quiet
"$PYTHON" -m pip install openai-whisper yt-dlp youtube-transcript-api --quiet

echo "===> [5/6] 安裝 gws $GWS_VERSION (macOS ARM64)"
GWS_URL="https://github.com/googleworkspace/cli/releases/download/v${GWS_VERSION}/gws_darwin_arm64"
curl -fsSL "$GWS_URL" -o /tmp/gws
sudo mkdir -p /usr/local/bin
sudo install -m 755 /tmp/gws /usr/local/bin/gws
echo "gws 版本：$(gws --version)"

echo "===> [5.5/6] 安裝 ffmpeg (Whisper 需要)"
FFMPEG_URL="https://evermeet.cx/ffmpeg/getrelease/ffmpeg/zip"
curl -fsSL "$FFMPEG_URL" -o /tmp/ffmpeg.zip
unzip -o /tmp/ffmpeg.zip -d /tmp/ffmpeg_extracted
sudo install -m 755 /tmp/ffmpeg_extracted/ffmpeg /usr/local/bin/ffmpeg
echo "ffmpeg 版本：$(ffmpeg -version 2>&1 | head -1)"

echo "===> [6/6] 安裝 Node.js $NODE_VERSION (yt-dlp n-challenge 需要)"
NODE_URL="https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-darwin-arm64.tar.gz"
curl -fsSL "$NODE_URL" -o /tmp/node.tar.gz
tar -xzf /tmp/node.tar.gz -C /tmp/
sudo cp "/tmp/node-v${NODE_VERSION}-darwin-arm64/bin/node" /usr/local/bin/node
echo "node 版本：$(node --version)"

echo ""
echo "======================================"
echo "安裝完成！接下來手動執行："
echo "  1. gws auth setup    ← 設定 Google OAuth"
echo "  2. gws auth login    ← 登入帳號"
echo "  3. source ~/.zshenv  ← 載入環境變數"
echo "======================================"
