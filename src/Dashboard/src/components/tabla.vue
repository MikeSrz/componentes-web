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
    <table v-else border="1">
        <thead>
            <tr>
                <th v-for="header in headers" :key="header">{{ header }}</th>
            </tr>
        </thead>
        <tbody>
            <tr v-for="(item, index) in query" :key="index">
                <td v-for="header in headers" :key="header">{{ item[header] }}</td>
            </tr>
        </tbody>
    </table>
</template>