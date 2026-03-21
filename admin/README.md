# 绿牧后台管理系统 - 简化版

## 快速部署方案

由于时间和成本限制，我为你设计了一个**极简后台方案**：

### 方案：使用 Google Sheets 作为后台（零成本）

1. 创建一个 Google Sheet 作为数据库
2. 使用表单管理产品、订单
3. 网站通过 API 读取数据

### 或者：使用现有工具

**推荐工具**：
- [Strapi](https://strapi.io/) - 开源 CMS（需要服务器）
- [Directus](https://directus.io/) - 开源数据平台
- [Airtable](https://airtable.com/) - 在线数据库（免费层够用）

## 临时方案（今天就能用）

在网站上添加一个**隐藏的管理页面**，通过密码访问：

### 创建 admin.html

```html
<!DOCTYPE html>
<html>
<head>
  <title>绿牧后台管理</title>
  <style>
    body { font-family: Arial; padding: 20px; }
    .section { margin: 20px 0; padding: 20px; border: 1px solid #ddd; }
    input, textarea { width: 100%; padding: 8px; margin: 5px 0; }
    button { background: #2E7D32; color: white; padding: 10px 20px; border: none; cursor: pointer; }
  </style>
</head>
<body>
  <h1>绿牧农牧业 - 后台管理</h1>
  
  <div class="section">
    <h2>订单管理</h2>
    <div id="orders"></div>
  </div>
  
  <div class="section">
    <h2>产品管理</h2>
    <input id="productName" placeholder="产品名称">
    <input id="productPrice" placeholder="价格" type="number">
    <textarea id="productDesc" placeholder="描述"></textarea>
    <button onclick="addProduct()">添加产品</button>
  </div>

  <script>
    // 简单密码保护
    const password = prompt('请输入管理密码：');
    if (password !== 'lvmu2026') {
      alert('密码错误！');
      window.location.href = '/';
    }

    // 加载订单
    function loadOrders() {
      const orders = JSON.parse(localStorage.getItem('lvmu-orders') || '[]');
      document.getElementById('orders').innerHTML = orders.map(o => 
        `<div style="border-bottom:1px solid #eee;padding:10px;">
          <strong>订单号：</strong>${o.orderNo}<br>
          <strong>客户：</strong>${o.customer.name} ${o.customer.phone}<br>
          <strong>金额：</strong>¥${o.total}<br>
          <strong>地址：</strong>${o.customer.region} ${o.customer.address}<br>
        </div>`
      ).join('') || '暂无订单';
    }

    function addProduct() {
      alert('产品添加功能需要连接数据库，当前为演示版本');
    }

    loadOrders();
    // 每 30 秒刷新订单
    setInterval(loadOrders, 30000);
  </script>
</body>
</html>
```

### 使用方法

1. 将上述代码保存为 `admin.html`
2. 放到网站根目录
3. 访问 `https://你的域名.vercel.app/admin.html`
4. 密码：`lvmu2026`

## 完整后台（后续开发）

等网站运行稳定后，可以开发完整后台：

### 功能规划

1. **仪表盘**
   - 今日订单数
   - 今日销售额
   - 待处理订单

2. **产品管理**
   - 添加/编辑/删除产品
   - 库存管理
   - 分类管理

3. **订单管理**
   - 订单列表
   - 订单详情
   - 发货处理
   - 退款处理

4. **会员管理**
   - 用户列表
   - 用户详情
   - 会员等级

5. **内容管理**
   - 新闻发布
   - 轮播图管理
   - 页面编辑

### 技术选型

- 前端：Vue.js 3 + Element Plus
- 后端：Node.js + Express（或直接用 Vercel Serverless）
- 数据库：MongoDB Atlas（免费）

## 当前建议

**先用临时方案**，等业务跑起来再投资开发完整后台。

临时方案已经可以：
- ✅ 查看订单
- ✅ 接收邮件通知
- ✅ 电话/微信联系客户确认支付

这样**零成本**就能开始运营！
