<script setup>
    const titulo = "Web-Components";
    const autorNombre = "Michael";
    const autorApellido = "Suarez";
</script>

<template>
    <div id = "introduccion">
        <h1>{{ titulo }}</h1>
        <h2>Una muestra de componentes web que puedo programar</h2>
        <h3>Desarrollado por: {{ autorNombre }} {{ autorApellido }}</h3>
    </div>
</template>

<style scoped>
   #introduccion {
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        justify-content: center;
    }
   h1  {
    font-size: 2.6em;
    font-weight: 700;
    color: rgba(29, 116, 255, 0.72);
   }
   h2 {
    font-size: 1.6em;
   }
   h3 {
    font-weight: 200;
   }
</style>


