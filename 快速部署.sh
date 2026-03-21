# 🚀 绿牧项目 - 快速部署脚本

## 一键部署网站到 Vercel

### 前提条件

1. 已安装 Node.js（v16+）
2. 已注册 Vercel 账号（https://vercel.com）

### 步骤

```bash
# 1. 安装 Vercel CLI
npm install -g vercel

# 2. 登录 Vercel
vercel login

# 3. 进入网站目录
cd /home/admin/openclaw/workspace/lvmu-ecommerce/website

# 4. 安装依赖
npm install

# 5. 本地测试（可选）
npm run dev
# 访问 http://localhost:3000

# 6. 部署到生产环境
vercel --prod
```

### 部署后会显示

```
✅  Production: https://lvmu-ecommerce-xxx.vercel.app
```

记下这个网址，就是你的网站域名！

### 激活邮件通知

1. 访问刚部署的网站
2. 提交一个测试订单（随便填写信息）
3. 检查邮箱：1131680431@qq.com
4. 找到 FormSubmit 的激活邮件
5. 点击 "Activate" 按钮

完成！现在所有订单都会发送到你的邮箱。

---

## 📱 小程序编译

```bash
# 进入小程序目录
cd /home/admin/openclaw/workspace/lvmu-ecommerce/miniprogram

# 安装依赖
npm install

# 开发模式（编译到 dist/dev/mp-weixin/）
npm run dev:mp-weixin

# 或生产模式（编译到 dist/build/mp-weixin/）
npm run build:mp-weixin
```

然后在微信开发者工具中导入 `dist/dev/mp-weixin/` 目录。

---

## 🎯 完整检查清单

### 网站部署
- [ ] 安装 Node.js
- [ ] 注册 Vercel 账号
- [ ] 运行 `vercel --prod`
- [ ] 记录网站地址
- [ ] 提交测试订单
- [ ] 激活 FormSubmit 邮箱
- [ ] 测试后台管理（/admin.html）

### 小程序开发
- [ ] 注册微信小程序账号
- [ ] 获取 AppID
- [ ] 编辑 `manifest.json` 填入 AppID
- [ ] 运行 `npm run dev:mp-weixin`
- [ ] 微信开发者工具导入
- [ ] 真机预览
- [ ] 提交审核

---

## 📞 需要帮助？

查看详细文档：
- 网站：`website/README.md`
- 小程序：`miniprogram/README.md`
- 部署指南：`docs/部署指南.md`
