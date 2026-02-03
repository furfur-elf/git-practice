#!/bin/bash

# Git Conflict 練習環境設置腳本
# 執行這個會建立模擬的 conflict 情境

set -e

echo "🎮 設置 Git Conflict 練習環境..."
echo ""

# 清理舊的練習環境
rm -rf main-repo alice bob

# 1. 建立「遠端 repo」（模擬 GitHub）
echo "📦 建立模擬的遠端 repo..."
mkdir main-repo
cd main-repo
git init --bare --initial-branch=main
cd ..

# 2. 建立 Alice 的 repo
echo "👩 建立 Alice 的工作環境..."
git clone main-repo alice 2>/dev/null
cd alice
git config user.name "Alice"
git config user.email "alice@example.com"
git config pull.rebase false  # 使用 merge 方式（比較容易理解 conflict）
git checkout -b main 2>/dev/null || true

# 建立初始檔案
echo "這是一個新功能" > feature.txt
git add feature.txt
git commit -m "初始化：新增功能檔案"
git push -u origin main
cd ..

# 3. 建立 Bob 的 repo
echo "👨 建立 Bob 的工作環境..."
git clone main-repo bob 2>/dev/null
cd bob
git config user.name "Bob"
git config user.email "bob@example.com"
git config pull.rebase false
cd ..

echo ""
echo "✅ 設置完成！"
echo ""
echo "📁 資料夾結構："
echo "   main-repo/  - 模擬的遠端 repo（像 GitHub）"
echo "   alice/      - Alice 的電腦（你扮演她）"
echo "   bob/        - Bob 的電腦（模擬同事）"
echo ""
echo "👉 現在請按照 README.md 的 Step 3 開始練習！"
echo ""
