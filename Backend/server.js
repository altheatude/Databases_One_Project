const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
    host: "localhost",
    user: "johndatabase",
    password: "sql",
    database: "Canadian_vehicle_registry",
});

app.get("/", (req, res) => {
    res.send("Backend working!");
});

/*db.query(
    "SELECT * FROM students WHERE id = 1",
    (err, results) => {
        if (err) {
            console.error(err);
            return;
        }

        console.log(results);
    }
);*/

// Fetch all students, or one student if ?id= is passed
app.get("/api/vehicles", (req, res) => {
    const { vin, make, model, year } = req.query;

    let sql = "SELECT * FROM Vehicles";
    const conditions = [];
    const params = [];

    if (vin) {
        conditions.push("VIN = ?");
        params.push(vin.trim());
    }

    if (make) {
        conditions.push("Make = ?");
        params.push(make.trim());
    }

    if (model) {
        conditions.push("Model = ?");
        params.push(model.trim());
    }

    if (year) {
        const parsedYear = Number(year);
        if (!Number.isInteger(parsedYear)) {
            return res.status(400).json({ error: "Invalid year parameter" });
        }
        conditions.push("Year = ?");
        params.push(parsedYear);
    }

    if (conditions.length > 0) {
        sql += " WHERE " + conditions.join(" AND ");
    }

    db.query(sql, params, (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).json({ error: "Database error" });
        }
        res.json(results);
    });
});

app.listen(5000, () => {
    console.log("Running on port 5000");
});