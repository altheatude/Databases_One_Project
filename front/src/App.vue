<script data>
  import Form from './Form.vue'
  export default {
    data() {
      return {
        vehicles: []
      }
    },
    methods: {
      async loadVehicles(vin = "") {
        const query = vin ? `?vin=${encodeURIComponent(vin)}` : "";
        const res = await fetch(`http://localhost:5000/api/vehicles${query}`);
        this.vehicles = await res.json();
        console.log(this.vehicles);
      }
    },
    components: {
      Form
    }
  }
</script>

<template>
  <Form :search="loadVehicles"></Form>
  <p id="results" v-for="vehicle in vehicles">
    <text>{{ vehicle.VIN }}</text>
    <text>{{ vehicle.Make }}</text>
    <text>{{ vehicle.Model }}</text>
    <text>{{ vehicle.Color }}</text>
  </p>
</template>
<style scoped>
  #results {
    display: grid;
  }
</style>
