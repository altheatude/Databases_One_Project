<script data>
  import Header from './Header.vue'
  import Form from './Form.vue'
  import Results from './Results.vue'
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
      Form,
      Header,
      Results
    }
  }
</script>

<template>
  <Header></Header>
  <Form :search="loadVehicles"></Form>
  <Results :vehicles="vehicles"></Results>

</template>
<style scoped>
</style>

<style>
  body {
    background-color: #0d0d0d;
  }
</style>
