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
<!--
  <p class="results" v-for="(vehicle, index) in vehicles" :key="index">
    <text>{{ vehicle.VIN }}</text>
    <text>{{ vehicle.Make }}</text>
    <text>{{ vehicle.Model }}</text>
    <text>{{ vehicle.Color }}</text>
    <text>{{ vehicle.Year }}</text>
    <text>{{ vehicle.Status }}</text>
  </p>
-->

  <table class="results">
    <tr>
      <th>VIN</th>
      <th>Make</th>
      <th>Model</th>
      <th>Color</th>
      <th>Year</th>
      <th>Status</th>
    </tr>
    <tr v-for="(vehicle, index) in vehicles" :key="index">
      <td>{{ vehicle.VIN }}</td>
      <td>{{ vehicle.Make }}</td>
      <td><text>{{ vehicle.Model }}</text></td>
      <td><text>{{ vehicle.Color }}</text></td>
      <td><text>{{ vehicle.Year }}</text></td>
      <td><text>{{ vehicle.Status }}</text></td>
    </tr>
  </table>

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
