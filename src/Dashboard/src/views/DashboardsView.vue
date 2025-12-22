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
                //Funcion Pública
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
            //Cuando Ya se ha ejecutado
            this.getClientes();
        }
    }
</script>

<template>
    <div>
        <h1>Dashboards</h1>
        <tabla :query="clientes"/>
    </div>
</template>