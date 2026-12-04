<script>
export default {
  name: "OwnerForm",
  props: {
    search: Function,
  },
  data() {
    return {
      name: "",
      address: "",
      phoneNumber: "",
      driversLicense: ""
    }
  }
}
</script>

<template>
  <form @submit.prevent="search(name, address, phoneNumber, driversLicense)">
    <div class="card">
      <h2><span class="mono">Name</span></h2>
      <input
      type="text"
      v-model="name"
      placeholder="  🔎︎ Enter Owner Name..."
      />
    </div>

    <div class="card">
      <h2><span class="mono">Address</span></h2>
      <input
      type="text"
      v-model="address"
      placeholder="  🔎︎ Enter Owner Address..."
      />
    </div>
    
    <div class="card">
      <h2><span class="mono">Phone Number</span></h2>
      <input
      type="text"
      v-model="phoneNumber"
      placeholder="  🔎︎ Enter Owner Phone Number..."
      />
    </div>
    
    <div class="card">
      <h2><span class="mono">Drivers License</span></h2>
      <input
      type="text"
      v-model="driversLicense"
      placeholder="  🔎︎ Enter Owner Drivers License..."
      />
    </div>

    <div class="button-container">
      <button><span class="mono">Load Owners</span></button>
      <button><span class="mono">Sort</span></button>
    </div>
  </form>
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
