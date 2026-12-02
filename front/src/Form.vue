<script>
export default {
  name: "Form",
  props: {
    search: Function,
  },
  data() {
    return {
      searchQuery: "",
    }
  }
}
</script>

<template>
  <form @submit.prevent="search(searchQuery)">
    <input
      type="text"
      v-model="searchQuery"
      placeholder="Enter Vehicle VIN..."
    />
    <button>Load Vehicles</button>
  </form>
</template>

<style scoped>
  form {
    display: flex;
    padding: 20px;
    background-color: antiquewhite;
    border-radius: 7px;
  }
  input {
    height: 40px;
    background-color: #262626;
    border-radius: 7px;
  }
  button {
    height: 40px;
    //background-color: #262626;
    border-radius: 7px;
  }
</style>
