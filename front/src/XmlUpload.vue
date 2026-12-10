<script>
import { XMLParser } from 'fast-xml-parser';
export default {
  name: "XmlUpload",
  data() {
    return {
      infos: []
    }
  },
  methods: {
    async loadXML(event) {
      const parser = new XMLParser({
        ignoreAttributes: false,
        attributeNamePrefix: "@_",
      });

      const input = event.target.querySelector('input[type="file"]');
      const file = input?.files?.[0];
      if (!file) return;

      const text = await file.text();
      const parsed = parser.parse(text);
      console.log(parsed);
      this.infos = parsed.ProvincialRegistry.Vehicle;
      console.log(typeof this.infos);
    }
  }
}
</script>

<template>
  <form @submit.prevent="loadXML($event)">
    <div class="card">
      <h2><span class="mono">Upload XML File</span></h2>
      <div id="buttonContainer">
        <input class="browse" type="file" name="uploadedXML" accept=".xml,application/xml,text/xml">
        <input class="submit mono" type="submit">
      </div>
    </div>
  </form>
  <!-- prototype code
  <p v-for="info in infos">
    <text>{{ info.VIN }}</text>
    <text>{{ info.Make }}</text>
    <text>{{ info.Model }}</text>
    <text v-if="Array.isArray(info.Registrations.Registration)">
      <p>Registrations</p>
        <div v-for="i in info.Registrations.Registration">
          <text>{{ i.RegistrationStart }}</text>
          <text>{{ i.RegistrationEnd }}</text>
          <text>{{ i.Owner.FullName }}</text>
          <text>{{ i.Owner.Address }}</text>
          <text>{{ i.Owner.PhoneNumber }}</text>
          <text>{{ i.Owner.DriverLicense }}</text>
        </div>
      <p>
        ​
      </p>
    </text>
    <text v-else>
      <text>{{ info.Registrations.Registration.RegistrationStart }}</text>
      <text>{{ info.Registrations.Registration.RegistrationEnd }}</text>
      <text>{{ info.Registrations.Registration.Owner.FullName }}</text>
      <text>{{ info.Registrations.Registration.Owner.Address }}</text>
      <text>{{ info.Registrations.Registration.Owner.PhoneNumber }}</text>
      <text>{{ info.Registrations.Registration.Owner.DriverLicense }}</text>
    </text>
    <h2>​</h2>
  </p>
  -->
  <h3><span class="mono">{{ infos.length }} Matching Results</span></h3>
  <table class="results">
    <thead>
      <tr>
        <th>Name</th>
        <th>Address</th>
        <th>Phone Number</th>
        <th>Drivers License</th>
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
    <template v-for="(info, index) in infos" :key="index">
      <template v-if="Array.isArray(info.Registrations?.Registration)">
        <tr v-for="(reg, rIndex) in info.Registrations.Registration" :key="`${index}-${rIndex}`">
          <td>{{ reg.Owner?.FullName }}</td>
          <td>{{ reg.Owner?.Address }}</td>
          <td>{{ reg.Owner?.PhoneNumber }}</td>
          <td>{{ reg.Owner?.DriverLicense }}</td>
          <td>{{ info.VIN }}</td>
          <td>{{ info.Make }}</td>
          <td>{{ info.Model }}</td>
          <td>{{ info.Color }}</td>
          <td>{{ info.Year }}</td>
          <td>{{ info.ProvinceID }}</td>
          <td :class="info.Status.toLowerCase()">{{ info.Status }}</td>
          <td>{{
              Array.isArray(info.TheftReport)
                ? info.TheftReport[info.TheftReport.length - 1]?.DateReported?.slice(0, 10) ?? ""
                : info.TheftReport?.DateReported?.slice(0, 10) ?? ""
            }}</td>
        </tr>
      </template>
      <tr v-else>
        <td>{{ info.Registrations?.Registration?.Owner?.FullName }}</td>
        <td>{{ info.Registrations?.Registration?.Owner?.Address }}</td>
        <td>{{ info.Registrations?.Registration?.Owner?.PhoneNumber }}</td>
        <td>{{ info.Registrations?.Registration?.Owner?.DriverLicense }}</td>
        <td>{{ info.VIN }}</td>
        <td>{{ info.Make }}</td>
        <td>{{ info.Model }}</td>
        <td>{{ info.Color }}</td>
        <td>{{ info.Year }}</td>
        <td>{{ info.ProvinceID }}</td>
        <td :class="info.Status.toLowerCase()">{{ info.Status }}</td>
        <td>{{
            Array.isArray(info.TheftReport)
              ? info.TheftReport[info.TheftReport.length - 1]?.DateReported?.slice(0, 10) ?? ""
              : info.TheftReport?.DateReported?.slice(0, 10) ?? ""
            }}</td>
<!--        <td>{{ info.DateReported ? info.DateReported.slice(0, 10) : "" }}</td>-->
      </tr>
    </template>
    </tbody>
  </table>
</template>

<style scoped>
  /* prototype code
  h1 {
    color: white;
  }
  p {
    color: white;
    background-color: green;
  }
  */

/* table styles */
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

/****** form styles *******/
form {
    display: flex;
    justify-content: center;
    width: 100%;
    display: grid;
    grid-gap: 0.5rem;
    margin-top: 0.5rem;
    margin-bottom: 0.5rem;
  }

.submit {
    height: 40px;
    width: 50%;
    border-radius: 7px;
    font-size: 20px;
}

.browse::file-selector-button {
    height: 40px;
    width: 50%;
    border-radius: 7px;
    font-size: 20px;
    font-family: Courier New, Courier, monospace;
}

#buttonContainer {
  display: flex;
  justify-content: center;
}

  h2 {
    margin: 0;
    font-size: 20px;
  }

  p {
    margin: 0;
  }

  .card {
    padding: 10px;
    width: 40rem;
    height: 80px;
    border-radius: 7px;
    background-color: antiquewhite;
    display: grid;
  }

  .button-container {
    display: flex;
    justify-content: space-between;
    gap: 30px;
  }

  .results tr:hover {
    background-color: #abcbe6;
    transition-duration: 500ms;
}
</style>
