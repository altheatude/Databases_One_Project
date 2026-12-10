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
<!-- Prototype Code
  <p class="results" v-for="(vehicle, index) in vehicles" :key="index">
    <text>{{ vehicle.VIN }}</text>
    <text>{{ vehicle.Make }}</text>
    <text>{{ vehicle.Model }}</text>
    <text>{{ vehicle.Color }}</text>
    <text>{{ vehicle.Year }}</text>
    <text>{{ vehicle.Status }}</text>
  </p>
-->
  <h3><span class="mono">{{ vehicles.length }} Matching Results</span></h3>
  <table class="results">
    <thead>
      <tr>
        <th>VIN</th>
        <th>Make</th>
        <th>Model</th>
        <th>Color</th>
        <th>Year</th>
        <th>Region Code</th>
        <th>Status</th>
        <th>Date Report</th>
      </tr>
    </thead>
    <tbody>
      <tr v-for="(vehicle, index) in vehicles" :key="index">
        <td>{{ vehicle.VIN }}</td>
        <td>{{ vehicle.Make }}</td>
        <td>{{ vehicle.Model }}</td>
        <td>{{ vehicle.Color }}</td>
        <td>{{ vehicle.Year }}</td>
        <td>{{ vehicle.RegionCode }}</td>
        <td :class="vehicle.Status.toLowerCase()">{{ vehicle.Status }}</td>
        <td>{{ vehicle.DateReported ? vehicle.DateReported.slice(0, 10) : "" }}</td>
      </tr>
    </tbody>
  </table>
</template>

<style scoped>
  h3 {
    color: white;
    position: relative;
    text-align: center;
  }
  
.results {
    padding: 20px;
    margin: 0.5rem auto;
    border-radius: 7px;
    color: black;
    background-color: antiquewhite;
    border-collapse: collapse;
    width: 80%;
    table-layout: fixed;
    font-family: Courier New, Courier, monospace;
}

.results th,
.results td {
    border: 1px solid black;
    padding: 15px;
    text-align: left;
    overflow-wrap: break-word;
}

.results th {
    font-size: 20px;
    background-color: #97704F;
    color: white;
    text-align: center;
}

.results tr:nth-child(odd) {
    background-color: antiquewhite;
    color: #333;
}

.results tr:nth-child(even) {
    background-color: #E8D5BE;
    color: #333;
}

.stolen {
    color: red;
    font-weight: bold;
}

.recovered {
    color: blue;
    font-weight: bold;
}

.active {
    color: rgb(0, 206, 0);
    font-weight: bold;
}

.results tr:hover {
    background-color: #abcbe6;
    transition-duration: 500ms;
}
</style>
