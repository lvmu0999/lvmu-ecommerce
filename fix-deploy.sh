#!/bin/bash
# GitHub Pages 强制修复部署脚本

set -e

echo "🔧 开始修复 GitHub Pages 部署..."

cd /home/admin/openclaw/workspace/lvmu-ecommerce

# 步骤 1: 重新构建
echo "📦 步骤 1: 重新构建项目..."
cd website
npm run build
cd ..

# 步骤 2: 清理旧的构建文件
echo "🧹 步骤 2: 清理旧的构建文件..."
rm -rf assets
rm -f index.html
rm -f .nojekyll

# 步骤 3: 复制新构建的文件
echo "📋 步骤 3: 复制新构建的文件..."
cp website/dist/index.html .
cp -r website/dist/assets .
touch .nojekyll
touch assets/.nojekyll

# 步骤 4: 检查构建结果
echo "✅ 步骤 4: 检查构建结果..."
echo "index.html 内容:"
head -15 index.html
echo ""
echo "assets 目录:"
ls -la assets/

# 步骤 5: 提交并推送
echo "🚀 步骤 5: 提交并推送到 GitHub..."
git add -A
git commit -m "强制修复：重新构建并部署到 GitHub Pages

- 重新构建 Vue 3 项目
- 使用正确的 base 路径 /lvmu-ecommerce/
- 添加 .nojekyll 文件防止 Jekyll 处理
- 强制刷新 GitHub Pages 缓存

相关 Issue: GitHub Pages 部署失败排查" || echo "没有更改需要提交"

git push origin main

echo ""
echo "✅ 推送完成！"
echo ""
echo "⏳ 等待 GitHub Pages 部署（约 2-3 分钟）..."
echo ""
echo "📱 部署后请访问:"
echo "   https://lvmu0999.github.io/lvmu-ecommerce/"
echo ""
echo "🔍 查看部署状态:"
echo "   https://github.com/lvmu0999/lvmu-ecommerce/actions"
echo ""
echo "💡 如果还是空白，请按 Ctrl+Shift+R 强制刷新缓存"
