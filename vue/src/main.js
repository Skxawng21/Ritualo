import { createApp } from 'vue'
import './style.css'
import App from './App.vue'
import axios from './axios.js'
import router from './router/inedx.js'

createApp(App).use(router).use(axios).mount('#app')
