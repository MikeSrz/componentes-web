<script>
    import axios from "axios"; 
    export default {   
        data() {
            return {
                clientes: []
            }
        },
        methods:{
            getClientes() 
            {
                axios
                .get("http://localhost:9999/get/clientes")
                .then(response => {
                    this.clientes = response.data;
                    console.log(response); 
                })
                .catch(error => {
                    console.log(error);
                });
            }
        },
        mounted(){
            this.getClientes();
        }
    }
</script>

<template>
    <h1>Dashboards</h1>

    <p v-for="cliente in clientes"> {{cliente}} </p>
</template>