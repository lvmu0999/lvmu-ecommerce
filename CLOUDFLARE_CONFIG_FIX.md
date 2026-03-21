# 🔧 Cloudflare 构建配置修改指南

## 📍 当前位置

你已经在正确的页面：
https://dash.cloudflare.com/44c6a68efedc404c436064669cdd48c2/workers/services/view/lvmu-ecommerce/production/settings

---

## ⚡ 快速修改步骤（2 分钟）

### 步骤 1：找到 Build configuration

向下滚动页面，找到 **"Build"** 部分

你会看到：
```
⚠️ Your last build failed. View build

Git repository: lvmu0999/lvmu-ecommerce

Build configuration
  Build command: npm run build          [编辑按钮 ✏️]
  Deploy command: npx wrangler deploy
  Version command: npx wrangler versions upload
  Root directory: /
```

### 步骤 2：点击编辑按钮

点击 **"Build configuration"** 右侧的 **铅笔图标** ✏️

### 步骤 3：修改配置

在弹出的编辑框中，修改以下字段：

| 字段 | 当前值 | 修改为 |
|------|--------|--------|
| **Build command** | `npm run build` | `cd website && npm run build` |
| **Deploy command** | `npx wrangler deploy` | **（删除，留空）** |
| **Version command** | `npx wrangler versions upload` | **（删除，留空）** |
| **Root directory** | `/` | `website/dist` |

### 步骤 4：保存

点击 **"Save"** 或 **"Done"**

---

## 🚀 步骤 5：触发重新部署

保存后，返回 Deployments 页面：

1. 点击顶部导航栏的 **"Deployments"** 标签
2. 点击 **"Retry build"** 或 **"New deployment"**
3. 等待 2-3 分钟

---

## ✅ 验证成功

部署成功后：

1. **访问网站**：https://lvmu-ecommerce.pages.dev
2. **检查功能**：
   - 首页正常显示
   - 产品列表加载
   - 购物车可用
   - 联系表单可用

---

## 📸 截图参考

### 当前配置（需要修改）：
```
Build command:      npm run build              ✏️
Deploy command:     npx wrangler deploy
Version command:    npx wrangler versions upload
Root directory:     /
```

### 修改后的配置（目标）：
```
Build command:      cd website && npm run build    ✏️
Deploy command:     (empty)
Version command:    (empty)
Root directory:     website/dist
```

---

## 🔍 为什么这样修改？

### 问题原因：
当前配置把项目当成 Worker（后端函数），但我们是 Vue.js 静态网站。

### 解决方案：
- **`cd website && npm run build`**: 进入 website 目录再构建
- **`website/dist`**: 构建输出在 website/dist 目录
- **删除 Deploy command**: Pages 会自动部署构建产物，不需要 wrangler

---

## 💡 如果遇到问题

### 问题 1：找不到编辑按钮

**解决**：确保你在 Settings 页面，滚动到 Build 部分

### 问题 2：修改后仍然失败

**解决**：
1. 检查 GitHub Actions 权限
2. 查看构建日志
3. 截图发给我

### 问题 3：部署成功但页面空白

**解决**：
1. 检查 Root directory 是否正确（`website/dist`）
2. 清除浏览器缓存
3. 访问 `https://lvmu-ecommerce.pages.dev`（不是 workers.dev）

---

## 🎯 预期结果

修改并重新部署后：

✅ 构建成功（绿色 ✓）  
✅ 网站可访问：https://lvmu-ecommerce.pages.dev  
✅ 国内访问速度快  
✅ 以后每次 push 代码自动部署  

---

**开始修改吧！完成后告诉我！** 🚀
