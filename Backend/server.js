const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
    host: process.env.DB_HOST || "localhost",
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER || "johndatabase",
    password: process.env.DB_PASSWORD || "sql",
    database: process.env.DB_NAME || "Canadian_vehicle_registry",
});

// app.get("/", (req, res) => {
//     res.send("Backend working!");
// });

// Fetch all students, or one student if ?id= is passed
app.get("/api/vehicles", (req, res) => {
    const { vin, make, model, color, year, region, status} = req.query;

    let sql = `
        SELECT 
            v.*,
            p.RegionCode,
            tr.DateReported
        FROM Vehicles v
        JOIN Provinces p ON v.ProvinceID = p.ProvinceID
        LEFT JOIN Theft_Reports tr ON v.VIN = tr.VIN
    `;
    const conditions = [];
    const params = [];

    if (vin) {
        conditions.push("v.VIN = ?");
        params.push(vin.trim());
    }

    if (make) {
        conditions.push("v.Make = ?");
        params.push(make.trim());
    }

    if (model) {
        conditions.push("v.Model = ?");
        params.push(model.trim());
    }

    if (color) {
        conditions.push("v.Color = ?");
        params.push(color.trim());
    }
    if (year) {
        const parsedYear = Number(year);
        if (!Number.isInteger(parsedYear)) {
            return res.status(400).json({ error: "Invalid year parameter" });
        }
        conditions.push("v.Year = ?");
        params.push(parsedYear);
    }
    if (region) {
        conditions.push("p.RegionCode = ?");
        params.push(region.trim());
    }
    if (status) {
        conditions.push("v.Status = ?");
        params.push(status.trim());
    }
    // if (date) {
    //     conditions.push("DATE(tr.DateReported) = ?");
    //     params.push(status.trim());
    // }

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

app.get("/api/owners", (req, res) => {
    const { name, address, phone, license} = req.query;

    let sql = "SELECT * FROM Owners";
    const conditions = [];
    const params = [];

    if (name) {
        conditions.push("FullName = ?");
        params.push(name.trim());
    }

    if (address) {
        conditions.push("Address = ?");
        params.push(address.trim());
    }

    if (phone) {
        conditions.push("PhoneNumber = ?");
        params.push(phone.trim());
    }

    if (license) {
        conditions.push("DriverLicense = ?");
        params.push(license.trim());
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

app.get("/api/statistics", (req, res) => {
    let sql = `SELECT Vehicles.Make,Vehicles.Model,
        COUNT(DISTINCT Vehicles.VIN) AS TotalStolen
        FROM Vehicles
        JOIN Theft_Reports
        ON Vehicles.VIN=Theft_Reports.VIN
        GROUP BY Vehicles.Make,Vehicles.Model
        ORDER BY TotalStolen DESC
        LIMIT 10`;

    db.query(sql, (err, results) => {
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