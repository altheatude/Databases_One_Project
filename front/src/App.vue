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
      async loadVehicles(vin = "", make = "", model = "", color = "", year = "") {
        const params = new URLSearchParams();

        if (vin.trim()) params.append("vin", vin.trim());
        if (make.trim()) params.append("make", make.trim());
        if (model.trim()) params.append("model", model.trim());
        if (color.trim()) params.append("color", color.trim());
        if (String(year).trim()) params.append("year", String(year).trim());

        const queryString = params.toString();
        const url = `http://localhost:5000/api/vehicles${queryString ? `?${queryString}` : ""}`;

        try {
          const res = await fetch(url);
          if (!res.ok) {
            throw new Error(`Request failed with status ${res.status}`);
          }
          this.vehicles = await res.json();
          console.log(this.vehicles);
        } catch (err) {
          console.error("Failed to load vehicles:", err);
        }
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
