import { createRouter, createWebHistory } from 'vue-router'

const routes = [
    {
        path: '/Home',
        name: 'Home',
        component: () => import("../views/HomeView.vue")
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
        component: () => import("../views/ImagenesView.vue")
    },
    {
        path: '/Login',
        name: 'login',
        component: () => import("../views/LoginView.vue")
    }
]
const router = createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),
    routes
})

export default router