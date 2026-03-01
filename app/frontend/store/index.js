import { createStore } from 'vuex'
import { my_data } from './modules/my_data'

const store = createStore({
  modules: {
    layout: {
      namespaced: true,
      state: {
        snackbar: '',
      },
      mutations: {
        setSnackbar(state, message) {
          state.snackbar = message
        },
      },
    },
    my_data,
  },
})

export default store
