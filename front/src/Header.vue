<script>
export default {
  name: "Header",
  emits: ["updateSelected"],
  data() {
    return {
      selected: "vehicle"
    }
  }
}
</script>

<template>
  <header>
    <h1><span class="mono">Canadian Vehicle Registry</span></h1>
    <div class="dropdown">
      <h2><span class="mono">Change type</span></h2>
      <select v-model="selected" @change="$emit('updateSelected', selected)">
        <option disabled value="">Please select one</option>
        <option value="vehicle">Vehicle</option>
        <option value="owner">Owner</option>
        <option value="dropbox">Dropbox</option>
      </select>
    </div>
    <img src="../public/canadaFlag.png" alt="Canadian flag">
  </header>
</template>

<style scoped>
  header {
    background-color: #262626;
    width: 100%;
    height: 80px;
    display: flex;
    justify-content: space-between;
    margin-bottom: 30px;
  }

  h1 {
    color: lightgray;
    font-size: 30px;
    margin-top: auto;
    margin-bottom: auto;
    margin-left: 2%;
  }

  h2 {
    text-align: center;
    color: lightgray;
    margin-bottom: 5px;
    font-size: 17px;
  }

  img {
      margin-right: 10px;
      margin-left: 10px;
  }

  .dropdown {
    margin-top: auto;
    margin-bottom: auto;
  }
</style>
