# Vercel 部署指南

## 🚀 快速部署（推荐方式）

### 方式 1：通过 Vercel Dashboard 部署（最简单）

#### 步骤 1：访问 Vercel 项目
打开：https://vercel.com/new

#### 步骤 2：导入 Git 仓库
1. 点击 **"Import Git Repository"**
2. 选择 GitHub 账号
3. 找到 `lvmu0999/lvmu-ecommerce` 仓库
4. 点击 **"Import"**

#### 步骤 3：配置构建设置

**Framework Preset**: `Vue.js`

**Root Directory**: `website`

**Build Command**: `npm run build`

**Output Directory**: `dist`

**Install Command**: `npm install`

#### 步骤 4：部署
1. 点击 **"Deploy"**
2. 等待 2-3 分钟
3. 部署成功后会显示访问 URL

---

### 方式 2：使用 Vercel CLI（适合开发者）

```bash
# 安装 Vercel CLI
npm install -g vercel

# 进入项目目录
cd /home/admin/openclaw/workspace/lvmu-ecommerce/website

# 登录 Vercel
vercel login

# 部署到生产环境
vercel --prod
```

---

## ⚙️ 现有项目修复

如果已有 Vercel 项目但部署失败：

### 步骤 1：检查构建配置

访问：https://vercel.com/lvmu0999s-projects/lvmu-ecommerce/settings/builds

确保配置如下：
- **Framework**: Vue.js
- **Root Directory**: `website`
- **Build Command**: `npm run build`
- **Output Directory**: `dist`

### 步骤 2：重新部署

访问：https://vercel.com/lvmu0999s-projects/lvmu-ecommerce

点击 **"Redeploy"** 按钮重新构建

---

##  预期结果

部署成功后，你会获得：

1. **生产 URL**: `https://lvmu-ecommerce-nine.vercel.app`
2. **自动部署**: 每次 Git 推送自动构建
3. **全球 CDN**: 快速访问
4. **免费 HTTPS**: 自动证书

---

## 📸 配置截图参考

### 正确的构建配置
- Framework: Vue.js
- Root Directory: website
- Build Command: npm run build
- Output Directory: dist

---

## 🔍 故障排查

### 问题 1：部署失败
检查 `vercel.json` 配置是否正确

### 问题 2：空白页面
检查 `vite.config.js` 的 `base` 设置
- Vercel 部署应该使用 `base: '/'`
- 不是 `/lvmu-ecommerce/`

### 问题 3：404 错误
确保 Output Directory 是 `dist` 而不是其他

---

## 💡 最佳实践

1. **连接 Git 仓库** - 实现自动部署
2. **启用 Preview Deployments** - 每次 PR 自动预览
3. **配置自定义域名** - 使用自己的域名
4. **启用 Analytics** - 查看访问统计
5. **启用 Speed Insights** - 性能监控

---

## 🌐 访问地址

部署完成后访问：
- **Vercel**: https://lvmu-ecommerce-nine.vercel.app
- **GitHub Pages**: https://lvmu0999.github.io/lvmu-ecommerce/ (备用)

---

创建时间：2026-03-21 23:15
