<script>
export default {
  name: "Form",
  props: {
    search: Function,
  },
  data() {
    return {
      vin: "",
      make: "",
      model: ""
    }
  }
}
</script>

<template>
  <form @submit.prevent="search(vin, make, model)">
    <input
      type="text"
      v-model="vin"
      placeholder="  🔎︎ Enter Vehicle VIN..."
    />
    <input
      type="text"
      v-model="make"
      placeholder="  🔎︎ Enter Vehicle Make..."
    />
    <input
      type="text"
      v-model="model"
      placeholder="  🔎︎ Enter Vehicle Model..."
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
    color: white;
    background-color: #262626;
    border-radius: 7px;
  }
  button {
    height: 40px;
    //background-color: #262626;
    border-radius: 7px;
  }
</style>
