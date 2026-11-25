const { createApp } = Vue

const app = createApp({
    data() {
        return {
            count: 0,
            students: [],
            searchQuery: ""
        }
    },
    methods: {
        addCount() {
            if (this.count < 10) this.count++;
        },
        async loadStudents(id = "") {
            const query = id ? `?id=${encodeURIComponent(id)}` : "";
            const res = await fetch(`http://localhost:5000/api/students${query}`);
            this.students = await res.json();
            console.log(this.students);
        }
    }
})

app.mount('#app')