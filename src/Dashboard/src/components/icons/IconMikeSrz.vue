<script setup>
// Al importar, Vite te devuelve la URL procesada del asset
import iconUrl from '@/assets/logo.svg'

const iconPath = iconUrl
</script>

<template>
  <img :src="iconPath" alt="MikeSrz's icon" />
</template>

<style scoped>
    img {
        max-width: 100%;
        max-height: 100%;
    }
</style>