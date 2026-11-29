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
    const { vin } = req.query;
    if (vin) {
        db.query("SELECT * FROM Vehicles WHERE VIN = ?", [vin], (err, results) => {
            if (err) {
                console.error(err);
                return res.status(500).json({ error: "Database error" });
            }
            res.json(results);
        });
    } else {
        db.query("SELECT * FROM Vehicles", (err, results) => {
            if (err) {
                console.error(err);
                return res.status(500).json({ error: "Database error" });
            }
            res.json(results);
        });
    }
});

app.listen(5000, () => {
    console.log("Running on port 5000");
});