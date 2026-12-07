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
      this.infos = parsed.Vehicles.Vehicle;
      console.log(typeof this.infos);
    }
  }
}
</script>

<template>
  <form @submit.prevent="loadXML($event)">
    <h1>Upload XML File</h1>
    <input type="file" name="uploadedXML" accept=".xml,application/xml,text/xml">
    <input type="submit">
  </form>
  <p v-for="info in infos">
    <text>{{ info.VIN }}</text>
    <text>{{ info.Make }}</text>
    <text>{{ info.Model }}</text>
    <text v-if="Array.isArray(info.Registrations.Registration)">
      <text>{{ info.Registrations.Registration.at(-1).Owner.FullName }}</text>
    </text>
    <text v-else>
      <text>{{ info.Registrations.Registration.Owner.FullName }}</text>
    </text>
<!--    {{
      Array.isArray(info.Registrations?.Registration)
        ? info.Registrations.Registration.at(-1)?.Owner?.FullName
        : info.Registrations?.Registration?.Owner?.FullName
    }}-->
  </p>
<!--  <p>{{ // infos[3].Registrations.Registration.at(-1).Owner.FullName }}</p>-->
</template>

<style scoped>
  h1 {
    color: white;
  }
  p {
    color: white;
    background-color: green;
  }
</style>
