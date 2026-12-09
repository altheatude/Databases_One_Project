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
  <button @click="loadStatistics()">Load Statistics</button>
  <div v-for="(stat, index) in stats" :key="index">
    <p>{{ stat.Make }}</p>
    <p>{{ stat.Model }}</p>
    <p>{{ stat.TotalStolen }}</p>
  </div>
</template>

<style scoped>
  p {
    color: white;
  }
</style>
