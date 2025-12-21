<script>
   import router from '@/router';

    export default {        
        computed: {
            rutas(){
             return router.getRoutes()
            }
        }
    }
    
</script>

<template>
    <div id="app">
        <ul>
            <li v-for="(item, index) in rutas">
                <RouterLink :to="item.path">{{ item.name }}</RouterLink>
            </li>
        </ul>    
    </div>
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


