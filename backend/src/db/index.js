import pg from "pg";
import dotenv from "dotenv";

dotenv.config();

// return DATE columns as "YYYY-MM-DD" strings instead of JS Date objects
pg.types.setTypeParser(1082, (val) => val);

const { Pool } = pg;

// In production (Railway) one DATABASE_URL is provided.
// On your own computer, the separate DB_* values from .env are used.
// DATABASE_SSL=true is only needed when connecting from outside Railway.
const ssl =
    process.env.DATABASE_SSL === "true" ? { rejectUnauthorized: false } : undefined;

const pool = process.env.DATABASE_URL
    ? new Pool({ connectionString: process.env.DATABASE_URL, ssl })
    : new Pool({
          user: process.env.DB_USER,
          host: process.env.DB_HOST,
          database: process.env.DB_NAME,
          password: process.env.DB_PASSWORD,
          port: process.env.DB_PORT
      });

pool.on("connect", () => {
    console.log("connected to postgres");
});

// An idle connection can drop. Log it instead of crashing the server.
pool.on("error", (err) => {
    console.error("Postgres connection error:", err.message);
});

export default pool;