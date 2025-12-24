<script>
   export default {
    computed:
        campos(){
            const campos = ['nombre','dni', 'apellido', 'direccion','tlf', 'precio']
            return campos
        }
   } 
    
</script>

<template>
    <form @submit.prevent="enviar"></form>
</template>

<style scoped>

</style>
