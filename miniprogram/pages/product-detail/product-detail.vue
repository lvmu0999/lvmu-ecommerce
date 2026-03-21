<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <view class="card">
      <view class="grid grid-cols-2 gap-4">
        <!-- 图片 -->
        <view class="h-48 bg-gray-200 rounded-lg flex items-center justify-center">
          <text class="text-gray-400">产品图片</text>
        </view>

        <!-- 信息 -->
        <view>
          <text class="text-sm text-primary bg-green-100 px-2 py-1 rounded">{{ product?.categoryName }}</text>
          <text class="text-xl font-bold mt-2 block">{{ product?.name }}</text>
          <text class="text-gray-600 text-sm mt-2 block">{{ product?.description }}</text>
          <view class="flex items-baseline gap-2 mt-4">
            <text class="text-3xl font-bold text-primary">¥{{ product?.salePrice }}</text>
            <text class="text-gray-500">/{{ product?.unit }}</text>
          </view>
          <view class="mt-2">
            <text :class="product?.stock > 0 ? 'text-green-600' : 'text-red-600'">
              库存：{{ product?.stock > 0 ? product?.stock : '缺货' }} {{ product?.unit }}
            </text>
          </view>
        </view>
      </view>

      <!-- 数量 -->
      <view class="flex items-center gap-4 mt-6">
        <text class="text-gray-600">数量：</text>
        <view class="flex items-center border rounded-lg">
          <button @click="quantity = Math.max(1, quantity - 1)" class="px-4 py-2">-</button>
          <text class="px-4">{{ quantity }}</text>
          <button @click="quantity++" class="px-4 py-2">+</button>
        </view>
        <text class="text-gray-500">{{ product?.unit }}</text>
      </view>

      <!-- 按钮 -->
      <view class="flex gap-4 mt-6">
        <button @click="addToCart" class="flex-1 bg-primary text-white py-3 rounded-lg font-bold">
          加入购物车
        </button>
        <button class="px-6 py-3 border-2 border-primary text-primary rounded-lg font-bold">
          收藏
        </button>
      </view>
    </view>

    <!-- 详情 -->
    <view class="card mt-4">
      <text class="text-lg font-bold block mb-4">产品详情</text>
      <view class="text-gray-600 text-sm leading-relaxed">
        <text class="font-bold block mb-2">产品特点：</text>
        <text class="block">• 优质原料，严格筛选</text>
        <text class="block">• 科学配方，营养均衡</text>
        <text class="block">• 适合西北地区气候条件</text>
        <text class="block">• 专业技术支持</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onLoad } from '@dcloudio/uni-app'

const quantity = ref(1)
const productId = ref(null)

const products = [
  { 
    id: 1, 
    name: '优质紫花苜蓿种子', 
    categoryName: '牧草种子',
    description: '高产耐旱，蛋白质含量高，适合西北地区种植', 
    salePrice: 158,
    stock: 500,
    unit: 'kg'
  },
  { 
    id: 2, 
    name: '青贮玉米种子', 
    categoryName: '牧草种子',
    description: '生物产量高，适口性好，牛羊喜食', 
    salePrice: 128,
    stock: 300,
    unit: 'kg'
  },
]

const product = computed(() => {
  return products.find(p => p.id === productId.value)
})

const addToCart = () => {
  if (product.value) {
    let cart = uni.getStorageSync('lvmu-cart') || []
    for (let i = 0; i < quantity.value; i++) {
      const existing = cart.find(item => item.id === product.value.id)
      if (existing) {
        existing.quantity++
      } else {
        cart.push({ ...product.value, quantity: 1 })
      }
    }
    uni.setStorageSync('lvmu-cart', cart)
    uni.showToast({
      title: `已添加 ${quantity.value} ${product.value.unit}`,
      icon: 'success'
    })
    quantity.value = 1
  }
}

onLoad((options) => {
  if (options.id) {
    productId.value = parseInt(options.id)
  }
})
</script>
