import { createWebHistory,createRouter  } from 'vue-router'
import Catalog from '../components/Catalog.vue'
import Product from '../components/Product.vue'

export default createRouter({
    history:createWebHistory(),
    routes:[
        {path:'/',component:Catalog},
        {path:'/product',component:Product}
    ]
}) 