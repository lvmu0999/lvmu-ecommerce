# 🚀 Gitee Pages 快速部署指南

## 方案 A：使用自动化脚本（推荐）

### 1️⃣ 获取 Gitee Token

访问：https://gitee.com/profile/personal_access_tokens

- 点击「生成新 Token」
- 勾选权限：**projects**（仓库）
- 点击「提交」
- 复制生成的 Token（类似：`xxxxxxxxxxxxxxxx`）

### 2️⃣ 在 Gitee 创建仓库

访问：https://gitee.com/new

- 仓库名称：`lvmu-ecommerce`
- 可见性：**公开** ⚠️（Pages 功能需要）
- **不要**勾选任何初始化文件（README、.gitignore、License 都不要）
- 点击「创建」

### 3️⃣ 执行部署脚本

```bash
# 设置 Token（替换为你的实际 token）
export GITEE_TOKEN=你的 token 在这里

# 执行部署
cd /home/admin/openclaw/workspace/lvmu-ecommerce
./deploy-to-gitee.sh
```

### 4️⃣ 启用 Pages 服务

访问：https://gitee.com/lvmu0999/lvmu-ecommerce/pages

- 来源分支：`main`
- 构建目录：`dist`
- ✅ 开启「自动更新」
- 点击「保存」

等待 1-3 分钟构建完成。

### 5️⃣ 访问网站

🌐 **https://lvmu0999.gitee.io/lvmu-ecommerce**

---

## 方案 B：完全手动（如果脚本有问题）

### 1️⃣ 创建仓库
同上，在 Gitee 创建公开仓库 `lvmu-ecommerce`

### 2️⃣ 推送代码

```bash
cd /home/admin/openclaw/workspace/lvmu-ecommerce/website

# 添加 Gitee remote（会提示输入用户名密码）
git remote add gitee https://gitee.com/lvmu0999/lvmu-ecommerce.git

# 推送
git push -u gitee main
```

如果提示认证，使用：
- 用户名：`lvmu0999`
- 密码：Gitee Token（不是登录密码）

### 3️⃣ 启用 Pages 服务
同上

---

## ⚠️ 常见问题

### Q: 推送失败，提示 403/认证错误
A: Token 权限不足或仓库不存在。确认：
- Token 已勾选 `projects` 权限
- 仓库已创建且是公开的

### Q: Pages 服务选项找不到
A: 确认仓库是**公开**的，私有仓库没有 Pages 功能

### Q: 部署后页面空白
A: 可能需要配置基础路径。编辑 `vite.config.js`：
```js
export default defineConfig({
  base: '/lvmu-ecommerce/',
  // ...其他配置
})
```
然后重新推送。

### Q: 路由问题（刷新 404）
A: Vue Router 使用 hash 模式：
```js
import { createWebHashHistory } from 'vue-router'
const router = createRouter({
  history: createWebHashHistory(),
  routes
})
```

---

## 📞 完成后

部署成功后，访问地址：
- **主地址**: https://lvmu0999.gitee.io/lvmu-ecommerce
- **备用地址**: https://gitee.com/lvmu0999/lvmu-ecommerce/pages

告诉我结果，我会帮你验证访问状态！✅
