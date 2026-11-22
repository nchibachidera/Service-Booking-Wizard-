import { readFile } from "node:fs/promises";
import pool from "../src/db/index.js";

const file = process.argv[2];

if (!file) {
  console.error("Usage: node scripts/run-sql.js sql/schema.sql");
  process.exit(1);
}

try {
  const sql = await readFile(file, "utf8");
  await pool.query(sql);
  console.log(`Ran ${file}`);
} catch (err) {
  console.error("Failed:", err.message);
  process.exitCode = 1;
} finally {
  await pool.end();
}