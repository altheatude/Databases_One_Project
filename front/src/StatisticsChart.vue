<script>
export default {
  name: "StatisticsChart",
  data() {
    return {
      stats: {}
    }
  },
  methods: {
    async loadStatistics() {
      const res = await fetch("http://localhost:5001/api/statistics");
      this.stats = await res.json();
      console.log(this.stats);
    }
  }
}
</script>

<template>
<!-- prototype code
  <button @click="loadStatistics()">Load Statistics</button>
  <div class ="card" v-for="(stat, index) in stats" :key="index">
    <p>{{ stat.Make }}</p>
    <p>{{ stat.Model }}</p>
    <p>{{ stat.TotalStolen }}</p>
  </div>
-->
  <div class="statistics-container">
    <button @click="loadStatistics()"><span class="mono">Load Statistics</span></button>
    <table class="statistics">
        <thead>
          <tr>
              <th>Make</th>
              <th>Model</th>
              <th>Total Stolen</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="(stat, index) in stats" :key="index">
              <td>{{ stat.Make }}</td>
              <td>{{ stat.Model }}</td>
              <td>{{ stat.TotalStolen }}</td>
          </tr>
        </tbody>
    </table>
  </div>
</template>

<style scoped>
  p {
    color: black;
  }

  .statistics-container {
    position: absolute;
    top: 0;
    left: calc(100% + 20px);
    display: flex;
    flex-direction: column;
    width: 390px;
}

  .statistics {
    padding: 20px;
    margin: 0.5rem auto;
    border-radius: 7px;
    color: black;
    background-color: antiquewhite;
    border-collapse: collapse;
    width: 390px;
    table-layout: fixed;
    font-family: Courier New, Courier, monospace;
}

.statistics th,
.statistics td {
    border: 1px solid black;
    padding: 15px;
    text-align: left;
    overflow-wrap: break-word;
}

.statistics th {
    font-size: 20px;
    background-color: #c74949;
    color: white;
    text-align: center;
}

.statistics tr:nth-child(odd) {
    background-color: antiquewhite;
    color: #333;
}

.statistics tr:nth-child(even) {
    background-color: #E8D5BE;
    color: #333;
}

button {
  height: 40px;
  width: 390px;
  margin-right: auto;
  margin-left: auto;
  border-radius: 7px;
  font-size: 20px;
}

.statistics tr:hover {
    background-color: #abcbe6;
    transition-duration: 500ms;
}

</style>
