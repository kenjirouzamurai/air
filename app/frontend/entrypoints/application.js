import { createApp } from 'vue'
import axios from 'axios'
import App from '../App.vue'
import router from '../router'
import store from '../store'
import vuetify from '../plugins/vuetify'

const token = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content')
if (token) {
  axios.defaults.headers.common['X-CSRF-Token'] = token
}

const app = createApp(App)

app.use(router)
app.use(store)
app.use(vuetify)

app.mount('#app')
