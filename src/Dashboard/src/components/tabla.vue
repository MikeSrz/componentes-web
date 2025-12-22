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
    <div v-if="headers.length === 0">No hay datos para mostrar</div>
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
        border: 1px solid black;
        border-radius: 3%;
        background-color: black;
    }
    .headers {
        padding: 0.2em;
    }
    .fields {
        font-weight: 300;
        color: white;
        border: 1px solid black;
        padding: 0.3em;
        background: #1E90FF;
    }
</style>