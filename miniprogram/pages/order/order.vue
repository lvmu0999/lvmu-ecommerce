<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <view class="text-center py-4">
      <text class="text-xl font-bold">确认订单</text>
    </view>

    <!-- 商品清单 -->
    <view class="card">
      <text class="font-bold block mb-4">商品清单</text>
      <view 
        v-for="item in cartItems" 
        :key="item.id"
        class="flex justify-between py-3 border-b last:border-b-0"
      >
        <view>
          <text class="block">{{ item.name }}</text>
          <text class="text-gray-500 text-sm">¥{{ item.salePrice }} × {{ item.quantity }}</text>
        </view>
        <text class="font-bold text-primary">¥{{ item.salePrice * item.quantity }}</text>
      </view>
      <view class="flex justify-between items-center mt-4 pt-4 border-t">
        <text class="font-bold">合计：</text>
        <text class="text-2xl font-bold text-primary">¥{{ cartTotal }}</text>
      </view>
    </view>

    <!-- 收货信息 -->
    <view class="card">
      <text class="font-bold block mb-4">收货信息</text>
      <view class="space-y-4">
        <input v-model="form.name" placeholder="收货人姓名" class="border rounded-lg px-4 py-2 w-full" />
        <input v-model="form.phone" placeholder="联系电话" type="number" class="border rounded-lg px-4 py-2 w-full" />
        <input v-model="form.region" placeholder="所在地区（省/市/区）" class="border rounded-lg px-4 py-2 w-full" />
        <textarea v-model="form.address" placeholder="详细地址" class="border rounded-lg px-4 py-2 w-full" rows="3" />
        <textarea v-model="form.remark" placeholder="备注（选填）" class="border rounded-lg px-4 py-2 w-full" rows="2" />
      </view>
    </view>

    <!-- 支付方式 -->
    <view class="card">
      <text class="font-bold block mb-4">支付方式</text>
      <view class="space-y-3">
        <view class="flex items-center gap-3 p-3 border rounded-lg bg-green-50">
          <radio :checked="true" color="#2E7D32" />
          <view>
            <text class="font-bold block">线下支付</text>
            <text class="text-gray-500 text-sm">提交订单后，客服联系您确认支付</text>
          </view>
        </view>
        <view class="flex items-center gap-3 p-3 border rounded-lg opacity-50">
          <radio :checked="false" disabled />
          <text>微信支付（即将上线）</text>
        </view>
      </view>
    </view>

    <!-- 提交按钮 -->
    <view class="fixed bottom-0 left-0 right-0 bg-white border-t p-4 safe-area-bottom">
      <view class="flex justify-between items-center mb-4">
        <text class="text-gray-600">应付金额</text>
        <text class="text-2xl font-bold text-primary">¥{{ cartTotal }}</text>
      </view>
      <button @click="submitOrder" class="w-full bg-primary text-white py-3 rounded-lg font-bold text-lg">
        提交订单
      </button>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'

const cartItems = ref([])
const cartTotal = computed(() => {
  return cartItems.value.reduce((sum, item) => sum + item.salePrice * item.quantity, 0)
})

const form = ref({
  name: '',
  phone: '',
  region: '',
  address: '',
  remark: ''
})

const submitOrder = () => {
  if (!form.value.name || !form.value.phone || !form.value.address) {
    uni.showToast({
      title: '请填写完整收货信息',
      icon: 'none'
    })
    return
  }

  // 生成订单号
  const orderNo = 'LM' + Date.now()
  const order = {
    orderNo,
    items: [...cartItems.value],
    total: cartTotal.value,
    customer: { ...form.value },
    status: 'pending',
    createdAt: new Date().toISOString()
  }

  // 保存订单
  let orders = uni.getStorageSync('lvmu-orders') || []
  orders.push(order)
  uni.setStorageSync('lvmu-orders', orders)

  // 清空购物车
  uni.removeStorageSync('lvmu-cart')

  uni.showModal({
    title: '订单提交成功',
    content: '客服将尽快与您联系确认支付事宜',
    showCancel: false,
    success: () => {
      uni.switchTab({
        url: '/pages/my-orders/my-orders'
      })
    }
  })
}

// 加载购物车
cartItems.value = uni.getStorageSync('lvmu-cart') || []
if (cartItems.value.length === 0) {
  uni.showToast({
    title: '购物车为空',
    icon: 'none'
  })
  setTimeout(() => {
    uni.navigateBack()
  }, 1500)
}
</script>

<style>
.safe-area-bottom {
  padding-bottom: env(safe-area-inset-bottom);
}
</style>
