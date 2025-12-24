<script>
    import axios from "axios"; 
    import tabla from "@/components/tabla.vue"

    export default {   
        components: {
            tabla
        },
        data() {
            return {
                //"Memoria" del componente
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
                    console.log(response); //Está interesante para ver el contenido crudo de la llamada a bd
                })
                .catch(error => {
                    console.log(error);
                });
            }
        },
        mounted(){
            //Llamamos a la funcion declarada en methods
            this.getClientes();
        }
    }
</script>

<template>
    <div>
        <h1>Dashboards</h1>
        <tabla :query="clientes"/> <!--Este clientes es el de data()-->
    </div>
</template>