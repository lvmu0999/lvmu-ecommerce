# ☁️ Cloudflare Pages 部署指南

## 📊 当前状态

**项目已创建**：`lvmu-ecommerce`  
**GitHub 仓库已连接**：`lvmu0999/lvmu-ecommerce`  
**最新状态**：构建失败（需要修复配置）

---

## 🔧 修复步骤（请在浏览器中完成）

### 步骤 1：访问项目设置

打开链接：
https://dash.cloudflare.com/44c6a68efedc404c436064669cdd48c2/workers/services/view/lvmu-ecommerce/production/settings

### 步骤 2：修改构建配置

找到 **"Build configuration"** 部分，点击右侧的编辑按钮（铅笔图标）

**修改以下配置**：

| 设置项 | 当前值 | 修改为 |
|--------|--------|--------|
| **Build command** | `npm run build` | `cd website && npm run build` |
| **Deploy command** | `npx wrangler deploy` | （留空） |
| **Root directory** | `/` | `website/dist` |

或者使用更简单的方式：

**直接上传 dist 目录**（推荐）：

1. 访问：https://dash.cloudflare.com/44c6a68efedc404c436064669cdd48c2/workers-and-pages/create
2. 选择 **"Direct Upload"**
3. 项目名：`lvmu-ecommerce`（使用已有项目）
4. 将 `/home/admin/openclaw/workspace/lvmu-ecommerce/website/dist` 文件夹的所有文件拖进去
5. 点击 **"Deploy"**

---

## 📦 本地构建文件位置

```
/home/admin/openclaw/workspace/lvmu-ecommerce/website/dist/
├── index.html
├── admin.html
└── assets/
    ├── index-C_bpKAnN.js (99 KB)
    ├── index-Bq6Wojx1.css (17 KB)
    ├── Home-Hm_YSt1H.js
    ├── Products-CrktZtUy.js
    ├── Cart-C4Z9Ht1u.js
    └── ... (共 15 个文件)
```

---

## 🚀 方式 A：直接上传（最快，推荐）

### 步骤：

1. 访问：https://pages.cloudflare.com
2. 登录账号（1131680431@qq.com）
3. 找到 `lvmu-ecommerce` 项目
4. 点击 **"Create deployment"** 或 **"Upload"**
5. 将 `dist` 文件夹的所有文件拖进去
6. 点击 **"Deploy"**

**部署时间**：1-2 分钟  
**成功后 URL**：`https://lvmu-ecommerce.pages.dev`

---

## 🔄 方式 B：GitHub 自动同步（一劳永逸）

### 步骤：

1. 访问：https://dash.cloudflare.com/44c6a68efedc404c436064669cdd48c2/workers/services/view/lvmu-ecommerce/production/settings

2. 找到 **"Build configuration"**

3. 点击编辑，修改配置：
   ```
   Build command: cd website && npm run build
   Build output directory: website/dist
   ```

4. 保存配置

5. 访问：https://dash.cloudflare.com/44c6a68efedc404c436064669cdd48c2/workers/services/view/lvmu-ecommerce/production/deployments

6. 点击 **"Retry build"** 或 **"New deployment"**

**以后每次 push 代码都会自动部署！**

---

## ✅ 验证部署成功

### 1. 访问网站

部署成功后访问：
- **Cloudflare Pages URL**: `https://lvmu-ecommerce.pages.dev`
- 或自定义域名（如果已配置）

### 2. 检查功能

- [ ] 首页正常显示
- [ ] 产品列表加载
- [ ] 购物车功能
- [ ] 联系表单
- [ ] 后台管理（`/admin.html`）

### 3. 测试邮件通知

1. 访问网站
2. 提交一个测试订单
3. 检查邮箱：1131680431@qq.com
4. 找到 FormSubmit 激活邮件
5. 点击 "Activate"

---

## 🔍 故障排查

### 问题 1：部署后页面空白

**原因**：构建输出目录配置错误

**解决**：
- 确保 Build output directory 是 `website/dist`
- 或直接上传 `dist` 目录的内容（不是 dist 文件夹本身）

### 问题 2：404 错误

**原因**：路由配置问题

**解决**：
- Cloudflare Pages 默认支持 SPA 路由
- 如果还有问题，在 `dist` 目录创建 `_routes.json`：

```json
{
  "version": 1,
  "include": ["/*"],
  "exclude": []
}
```

### 问题 3：国内访问慢

**原因**：CDN 节点未优化

**解决**：
- Cloudflare 在中国大陆有合作伙伴节点
- 确保 DNS 解析正确
- 考虑配置自定义域名并备案

---

## 📞 需要帮助？

如果遇到问题，请截图发送给我：
1. Cloudflare Pages 设置页面
2. 构建日志
3. 错误信息

我会立即帮你解决！

---

## 🎯 预期结果

部署成功后：

✅ 网站可访问：`https://lvmu-ecommerce.pages.dev`  
✅ 国内访问速度快  
✅ 自动 HTTPS 证书  
✅ 无限带宽（免费）  
✅ 推送代码自动部署（如果配置了 Git 同步）

---

**创建时间**: 2026-03-21 23:25  
**最后更新**: 2026-03-21 23:25
