<script>
export default {
  name: "Footer"
}
</script>

<template>
  <footer>
    <p><span class="mono">A project by: Aqueous, Misha, and Malcolm</span></p>

    <div id="logo-container">
        <img class="logos" src="../public/nodejs.png" alt="node.js logo">
        <img class="logos" src="../public/vue.png" alt="vue.js logo">
        <img class="logos" src="../public/docker.png" alt="docker logo">
        <img class="logos" src="../public/mysql.png" alt="mysql logo">
    </div>
  </footer>
</template>

<style scoped>
    footer {
        position: fixed;
        left: 0;
        bottom: 0;
        height: 40px;
        width: 100%;
        display: flex;
        justify-content: space-between;
        background-color: #0d0d0d;
    }

    #logo-container {
        display: flex;
        justify-content: space-between;
    }

    .logos {
        margin: 5px;
    }

    p {
        color: white;
        text-align: left;
        font-size: 12px;
        margin-top: auto;
        margin-bottom: auto;
        margin-left: 10px;
    }
</style>