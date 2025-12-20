<script setup>
import titulo from './components/titulo.vue'
import TheWelcome from './components/TheWelcome.vue'
import navegacion from './components/navegacion.vue'
import logotipo from './components/icons/IconMikeSrz.vue'
</script>

<template>
  <div id = "portal">
    <header>
      <titulo/>
      <navegacion/>
    </header>
      <logotipo class = "logo"/>
  </div>
  <footer>
    
  </footer>

</template>

<style scoped>
#portal {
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

.logo {
  display: block;
  width: 500px;
  margin-bottom: 2rem;
}

@media (min-width: 1024px) {
  #portal {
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

  .logo {
    margin: 0 2rem 0 0;
  }

  header .wrapper {
    display: flex;
    place-items: flex-start;
    flex-wrap: wrap;
  }
}
</style>
