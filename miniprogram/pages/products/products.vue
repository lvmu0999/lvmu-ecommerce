<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <!-- 筛选栏 -->
    <view class="card mb-4">
      <view class="flex gap-2">
        <picker :range="categories" @change="onCategoryChange" class="flex-1">
          <view class="border rounded-lg px-4 py-2 bg-white">
            <text>{{ selectedCategory }}</text>
          </view>
        </picker>
        <input 
          v-model="keyword" 
          placeholder="搜索产品" 
          class="border rounded-lg px-4 py-2 flex-1 bg-white"
        />
      </view>
    </view>

    <!-- 产品列表 -->
    <view class="grid grid-cols-2 gap-4 px-4">
      <view 
        v-for="product in filteredProducts" 
        :key="product.id"
        class="bg-white rounded-lg shadow overflow-hidden"
        @click="goToDetail(product.id)"
      >
        <view class="h-40 bg-gray-200 flex items-center justify-center">
          <text class="text-gray-400">图片</text>
        </view>
        <view class="p-3">
          <text class="text-xs text-primary bg-green-100 px-2 py-1 rounded">{{ product.categoryName }}</text>
          <text class="font-bold text-base mt-1 block truncate">{{ product.name }}</text>
          <text class="text-gray-600 text-xs mt-1 block line-clamp-2">{{ product.description }}</text>
          <view class="flex justify-between items-center mt-2">
            <text class="text-primary font-bold text-lg">¥{{ product.salePrice }}</text>
            <button 
              @click.stop="addToCart(product)"
              class="bg-primary text-white px-3 py-1 rounded text-sm"
            >
              加入购物车
            </button>
          </view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view v-if="filteredProducts.length === 0" class="text-center py-16">
      <text class="text-gray-400">暂无产品</text>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'

const selectedCategory = ref('全部分类')
const categories = ref(['全部分类', '牧草种子', '饲料', '养殖设备', '技术服务'])
const keyword = ref('')

const products = ref([
  { 
    id: 1, 
    name: '优质紫花苜蓿种子', 
    categoryName: '牧草种子',
    description: '高产耐旱，蛋白质含量高', 
    salePrice: 158,
    stock: 500
  },
  { 
    id: 2, 
    name: '青贮玉米种子', 
    categoryName: '牧草种子',
    description: '生物产量高，适口性好', 
    salePrice: 128,
    stock: 300
  },
  { 
    id: 3, 
    name: '牛羊配合饲料', 
    categoryName: '饲料',
    description: '营养均衡，促进生长', 
    salePrice: 268,
    stock: 1000
  },
  { 
    id: 4, 
    name: '智能喂食系统', 
    categoryName: '养殖设备',
    description: '定时定量，手机控制', 
    salePrice: 2880,
    stock: 50
  },
])

const filteredProducts = computed(() => {
  return products.value.filter(p => {
    const matchCategory = selectedCategory.value === '全部分类' || p.categoryName === selectedCategory.value
    const matchKeyword = !keyword.value || p.name.includes(keyword.value)
    return matchCategory && matchKeyword
  })
})

const onCategoryChange = (e) => {
  selectedCategory.value = categories.value[e.detail.value]
}

const addToCart = (product) => {
  let cart = uni.getStorageSync('lvmu-cart') || []
  const existing = cart.find(item => item.id === product.id)
  if (existing) {
    existing.quantity++
  } else {
    cart.push({ ...product, quantity: 1 })
  }
  uni.setStorageSync('lvmu-cart', cart)
  uni.showToast({
    title: '已加入购物车',
    icon: 'success'
  })
}

const goToDetail = (id) => {
  uni.navigateTo({
    url: `/pages/product-detail/product-detail?id=${id}`
  })
}
</script>
