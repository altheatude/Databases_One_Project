const { createApp } = Vue

const app = createApp({
    data() {
        return {
            count: 0,
            vehicles: [],
            searchQuery: ""
        }
    },
    methods: {
        addCount() {
            if (this.count < 10) this.count++;
        },
        async loadStudents(vin = "") {
            const query = vin ? `?vin=${encodeURIComponent(vin)}` : "";
            const res = await fetch(`http://localhost:5000/api/vehicles${query}`);
            this.vehicles = await res.json();
            console.log(this.vehicles);
        }
    }
})

app.mount('#app')