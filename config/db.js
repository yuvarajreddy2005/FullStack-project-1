const mysql = require("mysql2/promise");
require("dotenv").config();

const db = mysql.createPool({
    host: process.env.DB_HOST || "localhost",
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASSWORD || "Yuva@2005reddy",
    database: process.env.DB_NAME || "onlineExam1",
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

module.exports = db;