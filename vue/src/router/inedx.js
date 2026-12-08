import { createWebHistory,createRouter  } from 'vue-router'
import Catalog from '../components/Catalog.vue'

export default createRouter({
    history:createWebHistory(),
    routes:[
        {path:'/',component:Catalog},
    ]
}) 