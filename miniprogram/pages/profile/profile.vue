<template>
  <view class="min-h-screen bg-gray-50 pb-4">
    <view class="text-center py-4">
      <text class="text-xl font-bold">个人中心</text>
    </view>

    <!-- 用户信息 -->
    <view class="card text-center">
      <view class="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <text class="text-3xl font-bold text-primary">U</text>
      </view>
      <text class="font-bold text-lg">访客用户</text>
      <text class="text-gray-500 text-sm block mt-1">登录后享受更多服务</text>
      <button class="mt-4 bg-primary text-white px-8 py-2 rounded-full font-bold">
        立即登录
      </button>
    </view>

    <!-- 菜单 -->
    <view class="card mt-4 overflow-hidden p-0">
      <navigator url="/pages/my-orders/my-orders" class="flex justify-between items-center p-4 border-b">
        <text>我的订单</text>
        <text class="text-gray-400">→</text>
      </navigator>
      <navigator url="/pages/cart/cart" class="flex justify-between items-center p-4 border-b">
        <text>购物车</text>
        <text class="text-gray-400">→</text>
      </navigator>
      <view class="flex justify-between items-center p-4 border-b">
        <text>收货地址</text>
        <text class="text-gray-400">→</text>
      </view>
      <view class="flex justify-between items-center p-4">
        <text>联系客服</text>
        <text class="text-gray-400">→</text>
      </view>
    </view>

    <!-- 关于 -->
    <view class="card mt-4">
      <text class="font-bold block mb-2">绿牧农牧业</text>
      <text class="text-gray-500 text-sm">科技引领绿色农业，助力乡村振兴</text>
      <text class="text-gray-400 text-xs block mt-4">版本 1.0.0</text>
    </view>
  </view>
</template>

<script setup>
// 个人中心页面
</script>
