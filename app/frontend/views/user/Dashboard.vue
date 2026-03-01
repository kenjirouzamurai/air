<template>
  <div>
    <v-card class="mt-4">
      <v-card-title>
        <v-icon start>mdi-view-dashboard</v-icon>
        ダッシュボード
      </v-card-title>
      <v-card-text>
        <p>ログイン中: {{ myData.email }}</p>
      </v-card-text>
      <v-card-actions>
        <v-spacer />
        <v-btn color="error" variant="outlined" @click="logout">
          <v-icon start>mdi-logout</v-icon>
          ログアウト
        </v-btn>
      </v-card-actions>
    </v-card>
  </div>
</template>

<script>
import { mapState } from 'vuex'
import axios from 'axios'

export default {
  name: 'UserDashboard',
  computed: {
    ...mapState('my_data', ['myData']),
  },
  mounted() {
    this.$store.dispatch('my_data/fetchMyData')
  },
  methods: {
    logout() {
      const token = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content')
      axios
        .delete('/users/sign_out', {
          headers: { 'X-CSRF-Token': token },
        })
        .then(() => {
          window.location.href = '/users/sign_in'
        })
    },
  },
}
</script>
