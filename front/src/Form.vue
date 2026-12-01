<script>
export default {
  name: "Form",
  props: {
    search: Function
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
    <button ">Load Vehicles</button>
  </form>
</template>

<style scoped>
  form {
    background-color: antiquewhite;
    padding: 20px;
    display: flex;
  }
</style>
