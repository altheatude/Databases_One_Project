<script>
export default {
  name: "Form",
  props: {
    search: {
      type: Function,
      required: true
    },
    sort: {
      type: Function,
      required: true
    }
  },
  data() {
    return {
      vin: "",
      make: "",
      model: "",
      color: "",
      year: "",
      region: "",
      status: ""
    }
  }
}
</script>

<template>
  <form @submit.prevent="search(vin, make, model, color, year, region, status)">
    <div class="card">
      <h2><span class="mono">VIN</span></h2>
      <input
      type="text"
      v-model="vin"
      placeholder="  🔎︎ Enter Vehicle VIN..."
      />
    </div>

    <div class="card">
      <h2><span class="mono">Make</span></h2>
      <input
      type="text"
      v-model="make"
      placeholder="  🔎︎ Enter Vehicle Make..."
      />
    </div>

    <div class="card">
      <h2><span class="mono">Model</span></h2>
      <input
      type="text"
      v-model="model"
      placeholder="  🔎︎ Enter Vehicle Model..."
      />
    </div>

    <div class="card">
      <h2><span class="mono">Color</span></h2>
      <input
      type="text"
      v-model="color"
      placeholder="  🔎︎ Enter Vehicle Color..."
      />
    </div>

    <div class="card">
      <h2><span class="mono">Year</span></h2>
      <input
      type="text"
      v-model="year"
      placeholder="  🔎︎ Enter Vehicle Year..."
      />
    </div>
    <div class="card">
      <h2><span class="mono">Region Code</span></h2>
      <input
        type="text"
        v-model="region"
        placeholder="  🔎︎ Enter Vehicle Region Code..."
      />
    </div>
    <div class="card">
      <h2><span class="mono">Status</span></h2>
      <input
        type="text"
        v-model="status"
        placeholder="  🔎︎ Enter Vehicle Status..."
      />
    </div>
    <div class="button-container">
      <button><span class="mono">Load Vehicles</span></button>
    </div>
  </form>
  <button @click="sort"><span class="mono">Sort</span></button>
</template>

<style scoped>
  form {
    display: flex;
    justify-content: center;
    width: 100%;
    display: grid;
    grid-gap: 0.5rem;
    margin-top: 0.5rem;
    margin-bottom: 0.5rem;
  }

  input {
    height: 40px;
    background-color: antiquewhite;
    width: 200px;
    margin-top: 5px;
    border-style: none;
    border-bottom-style: solid;
    border-color: black;
  }

  input:focus-visible {
    outline: none;
  }

  button {
    height: 40px;
    width: 100%;
    border-radius: 7px;
    font-size: 20px;
  }

  h2 {
    margin: 0;
    font-size: 20px;
  }

  p {
    margin: 0;
  }

  .card {
    padding: 10px;
    width: 40rem;
    height: 80px;
    border-radius: 7px;
    background-color: antiquewhite;
    display: grid;
  }

  .button-container {
    display: flex;
    justify-content: space-between;
    gap: 30px;
  }
</style>
