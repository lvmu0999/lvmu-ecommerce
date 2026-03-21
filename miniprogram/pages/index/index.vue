<template>
  <view class="min-h-screen bg-gray-50">
    <!-- 头部 Banner -->
    <view class="bg-gradient-to-r from-green-600 to-green-800 h-48 flex items-center justify-center">
      <view class="text-center text-white">
        <text class="text-3xl font-bold">新源县绿牧农牧业</text>
        <text class="text-lg opacity-90 block mt-2">科技引领绿色农业</text>
      </view>
    </view>

    <!-- 核心优势 -->
    <view class="card">
      <text class="text-xl font-bold mb-4 block">为什么选择绿牧</text>
      <view class="grid grid-cols-2 gap-4">
        <view class="text-center">
          <view class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-2">
            <text class="text-2xl">💡</text>
          </view>
          <text class="font-bold">科技创新</text>
        </view>
        <view class="text-center">
          <view class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-2">
            <text class="text-2xl">🌿</text>
          </view>
          <text class="font-bold">绿色生态</text>
        </view>
        <view class="text-center">
          <view class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-2">
            <text class="text-2xl">👥</text>
          </view>
          <text class="font-bold">专业团队</text>
        </view>
        <view class="text-center">
          <view class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-2">
            <text class="text-2xl">✅</text>
          </view>
          <text class="font-bold">品质保障</text>
        </view>
      </view>
    </view>

    <!-- 热门产品 -->
    <view class="card">
      <text class="text-xl font-bold mb-4 block">热门产品</text>
      <view class="grid grid-cols-2 gap-4">
        <view 
          v-for="product in products" 
          :key="product.id"
          class="border rounded-lg overflow-hidden"
          @click="goToDetail(product.id)"
        >
          <view class="h-32 bg-gray-200 flex items-center justify-center">
            <text class="text-gray-400">图片</text>
          </view>
          <view class="p-2">
            <text class="font-bold text-sm block truncate">{{ product.name }}</text>
            <text class="text-primary font-bold mt-1 block">¥{{ product.salePrice }}</text>
          </view>
        </view>
      </view>
      <view class="text-center mt-4">
        <navigator url="/pages/products/products" class="text-primary font-bold">
          查看全部产品 →
        </navigator>
      </view>
    </view>

    <!-- CTA -->
    <view class="bg-primary text-white text-center py-8 mx-4 rounded-lg mb-4">
      <text class="text-xl font-bold block mb-2">有合作意向？</text>
      <text class="opacity-90 block mb-4">欢迎随时联系我们</text>
      <navigator url="/pages/profile/profile" class="bg-white text-primary px-8 py-2 rounded-full font-bold inline-block">
        立即咨询
      </navigator>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'

const products = ref([
  { id: 1, name: '优质紫花苜蓿种子', salePrice: 158 },
  { id: 2, name: '青贮玉米种子', salePrice: 128 },
  { id: 3, name: '牛羊配合饲料', salePrice: 268 },
  { id: 4, name: '智能喂食系统', salePrice: 2880 },
])

const goToDetail = (id) => {
  uni.navigateTo({
    url: `/pages/product-detail/product-detail?id=${id}`
  })
}
</script>
