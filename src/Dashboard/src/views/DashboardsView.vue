<script>
    export default {   
        methods:{
            getClientes() 
            {
                axios
                .get("localhost:8000/get/clientes")
                .then( //<-- funcion asincrona que se sobrecarga con la response de la pagina
                    function(res){ // res o la variable que quieras por aqui es la response 
                        console.log(res); 
                    }
                );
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