<script>
export default {
  onLaunch: function() {
    console.log('App Launch')
    // 初始化购物车
    const cart = uni.getStorageSync('lvmu-cart')
    if (!cart) {
      uni.setStorageSync('lvmu-cart', [])
    }
  },
  onShow: function() {
    console.log('App Show')
  },
  onHide: function() {
    console.log('App Hide')
  }
}
</script>

<style>
/* 全局样式 */
page {
  background-color: #F5F5F5;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
}

/* 主题色 */
.primary {
  color: #2E7D32;
}

.bg-primary {
  background-color: #2E7D32;
}

/* 按钮 */
.btn-primary {
  background-color: #2E7D32;
  color: #FFFFFF;
  border: none;
  border-radius: 8px;
  padding: 12px 24px;
  font-size: 16px;
}

.btn-primary:active {
  background-color: #1B5E20;
}

/* 卡片 */
.card {
  background-color: #FFFFFF;
  border-radius: 12px;
  padding: 16px;
  margin: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}
</style>
