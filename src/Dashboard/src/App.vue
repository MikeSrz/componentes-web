<script setup>
import titulo from './components/titulo.vue'
import navegacion from './components/navegacion.vue'
</script>

<template>
  <main>
      <header>
        <titulo/>
        <navegacion/>
      </header>

      <router-view v-slot="{ Component, route }">
        <transition name="fade" mode="out-in">
          <component 
            :is="Component" 
            :key="route.path"
            class="contenedor-vista"
          />
        </transition>
      </router-view>
  </main>
  
  <footer>
  </footer>
</template>

<style scoped>
main {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: space-around;
  padding: 2rem;
  width: 100%;
}

header {
  display: flex;
  flex-direction: column;
  line-height: 1.5;
  text-align: left;
}

.contenedor-vista {
  display: block;
  width: 500px;
  margin-bottom: 2rem;
  /* border: 1px dashed cyan;*/
}

.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.1s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}

@media (min-width: 1024px) {
  main {
    flex-direction: row; 
    justify-content: space-between; 
    align-items: center;
    max-width: 1280px; 
    margin: 0 auto;
  }
  
  header {
    display: flex;
    place-items: start;
    padding-right: calc(var(--section-gap) / 2);
  }

  .contenedor-vista {
    margin: 0 2rem 0 0;
  }
}
</style>