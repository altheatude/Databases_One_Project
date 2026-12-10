<script>
  import Header from './Header.vue'
  import VehicleForm from './VehicleForm.vue'
  import OwnerForm from './OwnerForm.vue'
  import Footer from './Footer.vue'
  import VehicleResults from './VehicleResults.vue'
  import OwnerResults from './OwnerResults.vue'
  import XmlUpload from "@/XmlUpload.vue"
  import StatisticsChart from "./StatisticsChart.vue"
  export default {
    data() {
      return {
        vehicles: [],
        owners: [],
        currentView: "vehicle"
      }
    },
    methods: {
      async loadVehicles(vin = "", make = "", model = "", color = "", year = "", region = "", status = "") {
        const params = new URLSearchParams();

        if (vin.trim()) params.append("vin", vin.trim());
        if (make.trim()) params.append("make", make.trim());
        if (model.trim()) params.append("model", model.trim());
        if (color.trim()) params.append("color", color.trim());
        if (String(year).trim()) params.append("year", String(year).trim());
        if (region.trim()) params.append("region", region.trim());
        if (status.trim()) params.append("status", status.trim());

        const queryString = params.toString();

        // switch to 5000 for dev build, 5001 for docker
        const url = `http://localhost:5001/api/vehicles${queryString ? `?${queryString}` : ""}`;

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
      },
      async loadOwners(name = "", address = "", number = "", license = "") {
        const params = new URLSearchParams();

        if (name.trim()) params.append("name", name.trim());
        if (address.trim()) params.append("address", address.trim());
        if (number.trim()) params.append("phone", number.trim());
        if (license.trim()) params.append("license", license.trim());

        const queryString = params.toString();

        // switch to 5000 for dev build, 5001 for docker
        const url = `http://localhost:5001/api/owners${queryString ? `?${queryString}` : ""}`;

        try {
          const res = await fetch(url);
          if (!res.ok) {
            throw new Error(`Request failed with status ${res.status}`);
          }
          this.owners = await res.json();
          console.log(this.owners);
        } catch (err) {
          console.error("Failed to load owners:", err);
        }
      },
      sort() {
        this.vehicles.sort((a, b) => a.Make.localeCompare(b.Make));
        console.log(this.vehicles);
      }
    },
    components: {
      Form: VehicleForm,
      OwnerForm,
      Header,
      Footer,
      Results: VehicleResults,
      OwnerResults,
      XmlUpload,
      StatisticsChart
    }
  }
</script>

<template>
  <Header @updateSelected="currentView = $event"></Header>
  <main>
    <div v-if="currentView === 'vehicle'">
      <div class="content-container">
        <Form :search="loadVehicles"></Form>
        <button @click="sort"><span class="mono">Sort</span></button>
        <StatisticsChart></StatisticsChart>
      </div>
      <Results :vehicles="vehicles"></Results>
    </div>
    <div v-if="currentView === 'owner'">
      <OwnerForm :search="loadOwners"></OwnerForm>
      <OwnerResults :owners="owners"></OwnerResults>
    </div>
    <XmlUpload v-if="currentView === 'dropbox'"></XmlUpload>
  </main>

  <Footer></Footer>
</template>

<style scoped>
</style>

<style>
html, body, div, span, object, iframe,
h1, h2, h3, h4, h5, h6, p, blockquote, pre,
abbr, address, cite, code,
del, dfn, em, img, ins, kbd, q, samp,
small, strong, sub, sup, var,
b, i,
dl, dt, dd, ol, ul, li,
fieldset, form, label, legend,
table, caption, tbody, tfoot, thead, tr, th, td,
article, aside, canvas, details, figcaption, figure,
footer, header, hgroup, menu, nav, section, summary,
time, mark, audio, video {
    margin:0;
    padding:0;
    border:0;
    outline:0;
    font-size:100%;
    vertical-align:baseline;
    background:transparent;
}

body {
    line-height:1;
}

article,aside,details,figcaption,figure,
footer,header,hgroup,menu,nav,section {
	display:block;
}

nav ul {
    list-style:none;
}

blockquote, q {
    quotes:none;
}

blockquote:before, blockquote:after,
q:before, q:after {
    content:'';
    content:none;
}

a {
    margin:0;
    padding:0;
    font-size:100%;
    vertical-align:baseline;
    background:transparent;
}

ins {
    background-color:#ff9;
    color:#000;
    text-decoration:none;
}

mark {
    background-color:#ff9;
    color:#000;
    font-style:italic;
    font-weight:bold;
}

del {
    text-decoration: line-through;
}

abbr[title], dfn[title] {
    border-bottom:1px dotted;
    cursor:help;
}

table {
    border-collapse:collapse;
    border-spacing:0;
}

hr {
    display:block;
    height:1px;
    border:0;
    border-top:1px solid #cccccc;
    margin:1em 0;
    padding:0;
}

input, select {
    vertical-align:middle;
}

/************END OF RESET CSS****************/

body {
    background-color: #0d0d0d;
    margin: 0;
}

#app {
    height: 100vh;
    display: flex;
    flex-direction: column;
    overflow: hidden;
}

main {
    flex: 1;
    min-height: 0;
    overflow-y: auto;
    padding-bottom: 40px;
    box-sizing: border-box;
}

.content-container {
    position: relative;
    width: 40rem;
    margin: 0.5rem auto;
}

.mono {
    font-family: Courier New, Courier, monospace;
}
</style>
