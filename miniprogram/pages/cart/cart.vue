<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <view class="text-center py-8">
      <text class="text-xl font-bold">购物车</text>
    </view>

    <!-- 空购物车 -->
    <view v-if="cartItems.length === 0" class="card text-center py-16">
      <text class="text-6xl block mb-4">🛒</text>
      <text class="text-gray-500">购物车是空的</text>
      <navigator url="/pages/products/products" class="text-primary font-bold block mt-4">
        去逛逛 →
      </navigator>
    </view>

    <!-- 购物车列表 -->
    <view v-else>
      <view 
        v-for="(item, index) in cartItems" 
        :key="item.id"
        class="card flex items-center gap-4"
      >
        <view class="w-20 h-20 bg-gray-200 rounded flex-shrink-0 flex items-center justify-center">
          <text class="text-gray-400 text-xs">图片</text>
        </view>

        <view class="flex-1">
          <text class="font-bold block">{{ item.name }}</text>
          <text class="text-primary font-bold mt-1 block">¥{{ item.salePrice }}</text>
        </view>

        <view class="flex items-center border rounded">
          <button @click="updateQuantity(index, item.quantity - 1)" class="px-3 py-1">-</button>
          <text class="px-3">{{ item.quantity }}</text>
          <button @click="updateQuantity(index, item.quantity + 1)" class="px-3 py-1">+</button>
        </view>

        <view class="text-right w-20">
          <text class="text-primary font-bold">¥{{ item.salePrice * item.quantity }}</text>
        </view>

        <button @click="removeItem(index)" class="text-red-500 p-2">
          <text>🗑️</text>
        </button>
      </view>

      <!-- 结算栏 -->
      <view class="fixed bottom-0 left-0 right-0 bg-white border-t p-4 safe-area-bottom">
        <view class="flex justify-between items-center mb-4">
          <text class="text-gray-600">共 {{ totalItems }} 件商品</text>
          <text class="text-2xl font-bold text-primary">¥{{ cartTotal }}</text>
        </view>
        <button @click="goToCheckout" class="w-full bg-primary text-white py-3 rounded-lg font-bold text-lg">
          去结算
        </button>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed, onShow } from 'vue'

const cartItems = ref([])

const totalItems = computed(() => {
  return cartItems.value.reduce((sum, item) => sum + item.quantity, 0)
})

const cartTotal = computed(() => {
  return cartItems.value.reduce((sum, item) => sum + item.salePrice * item.quantity, 0)
})

const loadCart = () => {
  cartItems.value = uni.getStorageSync('lvmu-cart') || []
}

const updateQuantity = (index, quantity) => {
  if (quantity >= 1) {
    cartItems.value[index].quantity = quantity
  } else {
    cartItems.value.splice(index, 1)
  }
  uni.setStorageSync('lvmu-cart', cartItems.value)
}

const removeItem = (index) => {
  cartItems.value.splice(index, 1)
  uni.setStorageSync('lvmu-cart', cartItems.value)
}

const goToCheckout = () => {
  uni.navigateTo({
    url: '/pages/order/order'
  })
}

onShow(() => {
  loadCart()
})
</script>

<style>
.safe-area-bottom {
  padding-bottom: env(safe-area-inset-bottom);
}
</style>
