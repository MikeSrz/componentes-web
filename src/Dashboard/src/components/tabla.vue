<script>
    export default {
        props: {
            query: {
                //Para asegurar que no se envíe nada raro
                type: Array,
                required: true
            }
        },
        computed: {
            headers() {
                if (this.query && this.query.length > 0) {
                    //Por que con hacerlo una vez nos basta.
                    return Object.keys(this.query[0]);
                }
                return [];
            }
        },
        mounted() {
            console.log("Tabla montada con datos:", this.query);
        }
    }
</script>
<template>
    <div v-if="headers.length === 0" class="error">Cargando...</div>
    <table v-else id = "tabla">
        <thead>
            <tr id="header">
                <th v-for="header in headers" :key="header" class="headers">{{ header }}</th>
            </tr>
        </thead>
        <tbody>
            <tr v-for="(item, index) in query" :key="index">
                <td v-for="header in headers" :key="header" class="fields">
                    {{ (item[header]) == null ? "Null": item[header] }}
                </td>
            </tr>
        </tbody>
    </table>
</template>

<style scoped>
    #tabla {
        padding: 0.2em;
        border-radius: 3% 3% 3% 3%;
        background-color: rgb(15, 20, 109);
    }
    .headers {
        color:aliceblue;
        padding: 0.2em;
    }
    .fields {
        font-weight: 300;
        text-align: center;
        color: white;
        padding: 0 0.5em;
        background: #1E90FF;
    }
    .error {
        display: flex;
        justify-content: center;
    }
</style>