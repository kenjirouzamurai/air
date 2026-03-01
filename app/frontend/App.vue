<template>
  <v-app>
    <v-app-bar color="primary" density="compact">
      <v-app-bar-title>Air</v-app-bar-title>
    </v-app-bar>

    <v-main>
      <v-container>
        <router-view />
      </v-container>
    </v-main>

    <v-snackbar v-model="showSnackbar" :timeout="3000" color="success">
      {{ snackbarMessage }}
    </v-snackbar>
  </v-app>
</template>

<script>
import { mapState } from 'vuex'

export default {
  name: 'App',
  computed: {
    ...mapState('layout', { snackbarMessage: 'snackbar' }),
    showSnackbar: {
      get() {
        return !!this.snackbarMessage
      },
      set() {
        this.$store.commit('layout/setSnackbar', '')
      },
    },
  },
}
</script>
