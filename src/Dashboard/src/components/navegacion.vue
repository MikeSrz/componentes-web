
<script setup>
    //Mi idea es hacer un banner que tenga rutas
    const direcciones = [
        {nombre: "Formulario", ruta: "./ruta1"},
        {nombre: "Imagenes", ruta: "./ruta2"},
        {nombre: "Login", ruta: "./ruta3"},
        {nombre: "Redes Sociales", ruta: "/ruta4"},
        {nombre: "Tabla Paginada", ruta: "/ruta5"}
    ]
</script>

<template>
    <ul id = "banner">
        <li v-for="(item, index) in direcciones">
            <a href="">{{ item.nombre }}</a>
        </li>
    </ul>    
</template>

<style scoped>
    #banner {
        display: flex;
        flex-direction: row;
        justify-content: space-around;
        align-items: center;
    }
    ul {
        list-style: none;
    }
    li {
        font-size: medium;
        padding: 1.4em;
        transition: background-color 0.3s ease; 
    }

    li:hover{
        background-color: rgb(0, 71, 226); 
    }

    a:hover{
        color: black;
    }
</style>


