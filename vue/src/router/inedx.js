import { createWebHistory,createRouter  } from 'vue-router'
import Catalog from '../components/Catalog.vue'
import Product from '../components/Product.vue'
import Cart from '../components/Cart.vue'
import Admin from '../components/Admin.vue'

export default createRouter({
    history:createWebHistory(),
    routes:[
        {path:'/',component:Catalog},
        {path:'/product',component:Product},
        {path:'/cart',component:Cart},
        {path:'/admin',component:Admin}
    ]
}) 