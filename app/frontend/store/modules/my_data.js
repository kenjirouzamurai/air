import axios from 'axios'

export const my_data = {
  namespaced: true,
  state: {
    myData: {
      id: null,
      email: null,
    },
  },
  mutations: {
    setMyData(state, myData) {
      state.myData = myData
    },
  },
  actions: {
    fetchMyData({ commit }) {
      axios.get('/api/my_data').then((response) => {
        commit('setMyData', response.data.my_data)
      })
    },
  },
}
