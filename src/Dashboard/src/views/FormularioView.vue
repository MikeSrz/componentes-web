<script>
    import axios from "axios";
    /*
        `id` int NOT NULL,
        `dni` varchar(9) NOT NULL,
        `nombre` varchar(20) DEFAULT NULL,
        `apellido1` varchar(40) DEFAULT NULL,
        `direccion` varchar(50) DEFAULT NULL,
        `tlf` varchar(9) DEFAULT NULL,
        `precio` float DEFAULT NULL,
    */
    export default{
        data(){
            return {
                campos: {
                    id: 0,
                    dni: "",
                    nombre: "",
                    apellido1: "",
                    direccion: "",
                    tlf: "",
                    precio: 0.0
                }
            }
        },
        methods: {
            crearCliente() {
                //Aquí creamos el axios que hace un insert
                axios
                .post("http://localhost:9999/api/clientes", this.campos)
                .then(response => {
                    console.log("Se ha guardado con éxito.", response.data)
                    this.limpiar()
                })
                .catch(error =>{
                    console.error("Error creating cliente:", error);
                })
            },
            limpiar(){
                this.campos = {
                    id: 0,
                    dni: "",
                    nombre: "",
                    apellido1: "",
                    direccion: "",
                    tlf: "",
                    precio: 0
                }
            }
        }
    }

</script>
<template>
    <div>
        <h1 class="titulo">Inserta un Cliente</h1> 
        <form @submit.prevent="crearCliente" class="formulario">
            <div class="campo">
                <label>ID: </label>
                <input v-model = "campos.id" required type="number">
            </div>

            <div class="campo">
                <label>DNI: </label>
                <input v-model = "campos.dni" required type="text" maxlength="9" placeholder="XXXXXXXXXA">
            </div>

            <div class="campo">
                <label>Nombre: </label>
                <input v-model = "campos.nombre" required type="text" maxlength="20" placeholder = "Juan">
            </div>

            <div class="campo">
                <label>Apellido: </label>
                <input v-model = "campos.apellido1" required type="text" maxlength="40" placeholder = "Guzmán">
            </div>

            <div class="campo">
                <label>Dirección: </label>
                <input v-model = campos.direccion type="text" maxlength="50" placeholder="C/Ospina 24">
            </div>

            <div class="campo">
                <label>Teléfono: </label>
                <input v-model = campos.tlf maxlength="9" placeholder="XXXXXXXXX">
            </div>

            <div class="campo">
                <label>Precio: </label>
                <input v-model = campos.precio type="number" step="0.01" placeholder="1,2">
            </div>

            <button class="boton" type="submit">Enviar</button>
        </form>
    </div>
</template>

<style scoped>
    .formulario {
        color: #ffffff;
        font-weight: 500;
        display:flex;
        flex-direction: column; 
        gap: 10px;
        max-width: 25em;
        padding: 1.5em;
        border-radius: 0.5em;
        background-color: #0077FF;
    }
    .campo {
        display: flex;
        justify-content: flex-start;
    }
    .campo label {
        width: 5em;
        margin-right: 10px;
        text-align: left;
    }

    .campo input{
        flex:1;
        padding: 5px;
        border: 1px solid #ccc;
    }
    .boton {
        flex: 0;
        padding: 5px 20px;
        border-radius: 0.2em;
        border: none;
        cursor: pointer;
        color: white;
        background-color: rgb(0, 41, 131)
    }
    .boton:hover {
        background-color: rgb(0, 162, 255)
    }
</style>
