<script>
export default {
  name: "Results",
  props: {
    vehicles: {
      type: Array,
      required: true
    }
  }
}
</script>

<template>
  <p class="results" v-for="(vehicle, index) in vehicles" :key="index">
    <text>{{ vehicle.VIN }}</text>
    <text>{{ vehicle.Make }}</text>
    <text>{{ vehicle.Model }}</text>
    <text>{{ vehicle.Color }}</text>
    <text>{{ vehicle.Year }}</text>
    <text>{{ vehicle.Status }}</text>
  </p>
</template>

<style scoped>
  .results {
    display: grid;
    padding: 20px;
    border-radius: 7px;
    color: lightgray;
    background-color: black;
  }
</style>
