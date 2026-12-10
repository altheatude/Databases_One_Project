<script>
export default {
  name: "OwnerResults",
  props: {
    owners: {
      type: Array,
      required: true
    }
  }
}
</script>

<template>
    <h3><span class="mono">{{ owners.length }} Matching Results</span></h3>
    <table class="results">
        <tr>
            <th>Name</th>
            <th>Address</th>
            <th>Phone Number</th>
            <th>Drivers License</th>
        </tr>
        <tr v-for="(owner, index) in owners" :key="index">
            <td>{{ owner.FullName }}</td>
            <td>{{ owner.Address }}</td>
            <td>{{ owner.PhoneNumber }}</td>
            <td>{{ owner.DriverLicense }}</td>
        </tr>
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

.results tr:hover {
    background-color: #abcbe6;
    transition-duration: 500ms;
}
</style>
