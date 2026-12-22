import { createWebHistory, createRouter } from 'vue-router'
import Catalog from '../components/Catalog.vue'
import Product from '../components/Product.vue'
import Cart from '../components/Cart.vue'
import Admin from '../components/Admin.vue'
import Login from '../components/Login.vue'
import Register from '../components/Register.vue'
import Account from '../components/Account.vue'
import CastomProduct from '../components/CastomProduct.vue'

export default createRouter({
    history: createWebHistory(import.meta.env.BASE_URL),
    routes: [
        { path: '/', component: Catalog },
        { path: '/product', component: Product },
        { path: '/cart', component: Cart },
        { path: '/admin', component: Admin },
        { path: '/login', component: Login },
        { path: '/register', component: Register },
        { path: '/account', component: Account },
        { path: '/castom', component: CastomProduct }
    ]
})
