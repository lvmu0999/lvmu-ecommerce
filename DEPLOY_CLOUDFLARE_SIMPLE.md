# 🚀 Cloudflare Pages 部署 - 网页上传指南

由于 CLI 需要 API Token，**网页上传更简单**！

---

## 📋 5 分钟完成部署

### 步骤 1：访问 Cloudflare Pages

打开：https://pages.cloudflare.com

### 步骤 2：登录

点击右上角 **"Log in"**，使用 GitHub 账号快捷登录。

### 步骤 3：创建项目

1. 点击 **"Create a project"**
2. 选择 **"Direct Upload"**（直接上传）
3. 输入项目名称：`lvmu-ecommerce`
4. 点击 **"Create project"**

### 步骤 4：上传 dist 目录

**方法 A：直接拖拽**
- 打开本地文件夹：`/home/admin/openclaw/workspace/lvmu-ecommerce/website/dist`
- 选中所有文件（Ctrl+A）
- 拖拽到网页上的上传区域

**方法 B：选择文件夹**
- 点击 **"Select folder"**
- 选择路径：`/home/admin/openclaw/workspace/lvmu-ecommerce/website/dist`

### 步骤 5：部署

点击 **"Deploy site"**

等待约 1-2 分钟，部署完成后会显示：
- ✅ **Deployment complete!**
- 🌐 **访问地址**：`https://lvmu-ecommerce.pages.dev`

---

## 🎉 完成！

访问你的网站：
- **https://lvmu-ecommerce.pages.dev**
- 国内访问速度很快！

---

## 📝 可选：自定义域名

如果需要用自己的域名：
1. 项目设置 → **Custom domains**
2. 点击 **"Add custom domain"**
3. 输入你的域名
4. 按提示配置 DNS

---

**现在打开 https://pages.cloudflare.com 开始部署吧！**

部署完成后告诉我网址，我帮你测试访问速度！
