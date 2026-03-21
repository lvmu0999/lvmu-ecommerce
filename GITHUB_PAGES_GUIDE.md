# GitHub Pages 部署指南

## ✅ 已完成

- ✅ 代码已推送到 GitHub：https://github.com/lvmu0999/lvmu-ecommerce
- ✅ dist 目录已包含在仓库中
- ✅ 仓库已公开

---

## 📋 启用 GitHub Pages（2 分钟）

### 步骤 1：访问仓库设置

打开：https://github.com/lvmu0999/lvmu-ecommerce/settings/pages

### 步骤 2：配置 Pages

1. **Source（来源）**：选择 `Deploy from a branch`
2. **Branch（分支）**：选择 `main`
3. **Folder（目录）**：选择 `/dist`
4. 点击 **Save**

### 步骤 3：等待部署

- GitHub 会自动构建（约 1-2 分钟）
- 页面顶部会显示部署状态
- 部署完成后会显示访问地址

### 步骤 4：访问网站

**访问地址**：`https://lvmu0999.github.io/lvmu-ecommerce`

---

## 🔍 验证部署

部署完成后，访问：
```bash
curl -I https://lvmu0999.github.io/lvmu-ecommerce
```

应该返回 `HTTP/1.1 200 OK`

---

## ⚠️ 注意事项

1. **国内访问速度**：GitHub Pages 在国内访问速度可能较慢，但通常可以访问
2. **HTTPS**：GitHub Pages 自动启用 HTTPS，无需额外配置
3. **自定义域名**：如需自定义域名，可在 Pages 设置中配置

---

## 🎯 如果访问慢

如果 GitHub Pages 访问速度慢，可以考虑：
- **Cloudflare Pages**：国内速度更快（https://pages.cloudflare.com）
- **阿里云 OSS**：商用推荐（成本约 100-200 元/年）

---

**更新时间**: 2026-03-21 16:22
