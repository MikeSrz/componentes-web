<script setup>
    const direcciones = [
        {nombre: "Home", ruta: "/Home"},
        {nombre: "Formulario", ruta: "/Formulario"},
        {nombre: "Imagenes", ruta: "/Imagenes"},
        {nombre: "Login", ruta: "/Login"},
        {nombre: "Dashboards", ruta: "/Dashboards"},
        {nombre: "Contacto", ruta: "/Contacto"}
    ]
</script>

<template>
    <ul>
        <li v-for="(item, index) in direcciones">
            <RouterLink :to="item.ruta">{{ item.nombre }}</RouterLink>
        </li>
    </ul>    
</template>

<style scoped>
    ul {
        display: flex;
        flex-direction: row;
        justify-content: space-around;
        align-items: center;
        list-style: none;
    }
    li {
        font-size: medium;
        padding: 1.4em;
        transition: background-color 0.3s ease; 
    }

    li:hover{
        background-color: rgb(0, 41, 131); 
    }

</style>


