#!/bin/bash
# Gitee Pages 部署脚本
# 使用方法：./deploy-to-gitee.sh

set -e

PROJECT_DIR="/home/admin/openclaw/workspace/lvmu-ecommerce/website"
GITEE_USER="lvmu0999"
GITEE_REPO="lvmu-ecommerce"

echo "🚀 Gitee Pages 部署脚本"
echo "========================"
echo ""

# 检查 GITEE_TOKEN 环境变量
if [ -z "$GITEE_TOKEN" ]; then
    echo "❌ 未设置 GITEE_TOKEN"
    echo ""
    echo "请按以下步骤获取 Token："
    echo "1. 访问 https://gitee.com/profile/personal_access_tokens"
    echo "2. 点击「生成新 Token」"
    echo "3. 勾选权限：projects（仓库）"
    echo "4. 复制生成的 Token"
    echo ""
    echo "然后执行："
    echo "  export GITEE_TOKEN=你的 token"
    echo "  $0"
    exit 1
fi

cd "$PROJECT_DIR"

echo "📁 项目目录：$PROJECT_DIR"
echo ""

# 检查 git 状态
if [ ! -d ".git" ]; then
    echo "❌ 不是 git 仓库，正在初始化..."
    git init
    git add .
    git commit -m "Initial commit"
fi

# 添加/更新 Gitee remote
echo "🔗 配置 Gitee 远程仓库..."
git remote remove gitee 2>/dev/null || true
git remote add gitee https://oauth2:${GITEE_TOKEN}@gitee.com/${GITEE_USER}/${GITEE_REPO}.git

# 推送代码
echo "📤 推送到 Gitee..."
git push -u gitee main 2>&1 || {
    echo ""
    echo "⚠️ 推送失败，可能原因："
    echo "1. Token 无效或过期"
    echo "2. 仓库不存在（需要先在 Gitee 创建）"
    echo ""
    echo "请先访问 https://gitee.com/new 创建仓库："
    echo "  - 仓库名称：${GITEE_REPO}"
    echo "  - 可见性：公开"
    echo "  - 不要初始化任何文件"
    exit 1
}

echo ""
echo "✅ 推送成功！"
echo ""
echo "📝 下一步：启用 Pages 服务"
echo "1. 访问 https://gitee.com/${GITEE_USER}/${GITEE_REPO}/pages"
echo "2. 选择分支：main"
echo "3. 构建目录：dist"
echo "4. 点击「保存」"
echo ""
echo "🌐 访问地址："
echo "https://${GITEE_USER}.gitee.io/${GITEE_REPO}"
echo ""
