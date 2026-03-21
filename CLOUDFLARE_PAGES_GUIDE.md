# Cloudflare Pages 部署指南（国内速度最快）

## 🌟 为什么选择 Cloudflare Pages

| 优势 | 说明 |
|------|------|
| 🚀 国内访问快 | 在中国大陆有 CDN 节点 |
| 💰 完全免费 | 无限带宽，无限请求 |
| 🔒 自动 HTTPS | 无需配置 SSL |
| 🎯 自定义域名 | 支持绑定自己的域名 |
| ⚡ 自动部署 | 连接 Git 后自动构建 |

---

## 📋 部署方法（2 种选择）

### 方法 1：网页上传（最简单，推荐）

#### 步骤 1：登录/注册

访问：https://pages.cloudflare.com

- 有账号直接登录
- 没有账号用 GitHub 账号快捷登录

#### 步骤 2：创建项目

1. 点击 **"Create a project"**
2. 选择 **"Direct Upload"**（直接上传）
3. 输入项目名称：`lvmu-ecommerce`
4. 点击 **"Create project"**

#### 步骤 3：上传文件

1. 将 `dist` 目录的所有文件拖拽到上传区域
2. 或者点击 **"Select folder"** 选择 `dist` 目录
3. 点击 **"Deploy site"**

#### 步骤 4：完成！

部署完成后会显示访问地址：
**https://lvmu-ecommerce.pages.dev**

---

### 方法 2：CLI 部署（适合自动化）

#### 安装 Wrangler

```bash
npm install -g wrangler
```

#### 登录 Cloudflare

```bash
wrangler login
```

会打开浏览器授权，点击 Allow 即可。

#### 部署项目

```bash
cd /home/admin/openclaw/workspace/lvmu-ecommerce/website/dist
wrangler pages deploy . --project-name=lvmu-ecommerce
```

#### 访问地址

部署成功后显示：
```
✨ Deployment complete!
🌐 Your deployment ID: xxxxxxx
🔗 Your site is live at: https://lvmu-ecommerce.pages.dev
```

---

## 🌍 访问地址

- **默认地址**：`https://lvmu-ecommerce.pages.dev`
- **国内访问**：✅ 速度快（有 CDN）
- **HTTPS**：✅ 自动启用

---

## 🎨 自定义域名（可选）

如果需要用自己的域名（如 `www.lvmu.com`）：

1. 在 Pages 项目设置 → **Custom domains**
2. 点击 **"Add custom domain"**
3. 输入你的域名
4. 按提示配置 DNS（添加 CNAME 记录）

---

## ⚙️ 高级配置

### 设置构建命令（如连接 Git）

如果以后想自动部署：

1. Pages 项目 → **Settings** → **Builds & deployments**
2. 连接 GitHub 仓库
3. 配置：
   - **Build command**：`npm run build`
   - **Build output directory**：`dist`
   - **Root directory**：`website`

### 环境变量

如需配置 API 密钥等：
- Settings → **Environment variables**
- 添加变量名和值

---

## 📊 免费额度

| 项目 | 免费额度 |
|------|----------|
| 网站数量 | 无限 |
| 带宽 | 无限 |
| 请求数 | 无限 |
| 构建分钟数 | 500 分钟/月 |
| 自定义域名 | 支持 |

**完全够用！**

---

## 🚀 立即部署

**推荐用方法 1（网页上传）**，5 分钟搞定！

部署完成后告诉我，我帮你测试访问速度！

---

**更新时间**: 2026-03-21 16:25
