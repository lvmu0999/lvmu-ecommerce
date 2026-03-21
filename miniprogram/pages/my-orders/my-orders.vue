<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <view class="text-center py-4">
      <text class="text-xl font-bold">我的订单</text>
    </view>

    <!-- 空状态 -->
    <view v-if="orders.length === 0" class="card text-center py-16">
      <text class="text-6xl block mb-4">📦</text>
      <text class="text-gray-500">暂无订单</text>
      <navigator url="/pages/products/products" class="text-primary font-bold block mt-4">
        去购物 →
      </navigator>
    </view>

    <!-- 订单列表 -->
    <view v-else>
      <view 
        v-for="order in orders" 
        :key="order.orderNo"
        class="card mb-4"
      >
        <view class="flex justify-between items-start mb-4 pb-4 border-b">
          <view>
            <text class="font-bold">订单号：{{ order.orderNo }}</text>
            <text class="text-gray-500 text-sm block mt-1">{{ formatDate(order.createdAt) }}</text>
          </view>
          <text :class="getStatusClass(order.status)" class="px-3 py-1 rounded-full text-sm">
            {{ getStatusText(order.status) }}
          </text>
        </view>

        <view class="space-y-2 mb-4">
          <view v-for="item in order.items" :key="item.id" class="flex justify-between text-sm">
            <text>{{ item.name }} × {{ item.quantity }}</text>
            <text>¥{{ item.salePrice * item.quantity }}</text>
          </view>
        </view>

        <view class="flex justify-between items-center pt-4 border-t">
          <view>
            <text class="text-gray-600 block">{{ order.customer.name }} {{ order.customer.phone }}</text>
            <text class="text-gray-600 text-sm">{{ order.customer.region }} {{ order.customer.address }}</text>
          </view>
          <text class="text-2xl font-bold text-primary">¥{{ order.total }}</text>
        </view>

        <view class="flex justify-end gap-3 mt-4">
          <button class="px-4 py-2 border rounded text-sm">查看详情</button>
          <button 
            v-if="order.status === 'pending'" 
            @click="contactPay(order)"
            class="px-4 py-2 bg-primary text-white rounded text-sm"
          >
            联系支付
          </button>
        </view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, onShow } from 'vue'

const orders = ref([])

const loadOrders = () => {
  orders.value = uni.getStorageSync('lvmu-orders') || []
  orders.value.reverse()
}

const formatDate = (dateStr) => {
  return new Date(dateStr).toLocaleString('zh-CN')
}

const getStatusText = (status) => {
  const map = {
    pending: '待付款',
    paid: '已付款',
    shipped: '已发货',
    completed: '已完成'
  }
  return map[status] || status
}

const getStatusClass = (status) => {
  const map = {
    pending: 'bg-yellow-100 text-yellow-800',
    paid: 'bg-blue-100 text-blue-800',
    shipped: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const contactPay = (order) => {
  uni.makePhoneCall({
    phoneNumber: '13800000000'
  })
}

onShow(() => {
  loadOrders()
})
</script>
