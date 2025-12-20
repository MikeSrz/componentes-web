import { createRouter, createWebHistory } from 'vue-Router'

const routes = [
    {
        path: '/',
        name: 'home',
        component: () => import('../views/HomeView.vue')
    },
    {
        path: '/formulario',
        name: 'formulario',
        component: () => import("../views/FormularioView.vue") 
    },
    {
        path: '/Dashboards',
        name: 'Dashboards',
        component: () => import("../views/DashboardsView.vue")
    },
    {
        path: '/Contacto',
        name: 'Contacto',
        component: () => import("../views/ContactoView.vue")
    },
    {
        path: '/Imagenes',
        name: 'Imagenes',
        component: () => import("../views/Imagenes.vue")
    }
]
const router = createRouter({
        history: createWebHistory(import.meta.env.BASE_URL),
        routes
})

    export default router