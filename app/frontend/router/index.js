import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'
import UserDashboard from '../views/user/Dashboard.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: Home,
  },
  {
    path: '/user',
    name: 'UserDashboard',
    component: UserDashboard,
  },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

export default router
