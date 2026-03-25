import express from 'express';
import cors from 'cors';
import { Pool } from 'pg';

const app = express();
const port = Number(process.env.PORT || 4000);
const databaseUrl = process.env.DATABASE_URL || 'postgresql://postgres:postgres@localhost:5432/teamdb';

const pool = new Pool({ connectionString: databaseUrl });

app.use(cors());
app.use(express.json());

app.get('/api/health', async (_req, res) => {
  try {
    const result = await pool.query('SELECT NOW()');
    res.json({ status: 'ok', database: 'connected', time: result.rows[0].now });
  } catch (error) {
    res.status(500).json({ status: 'error', message: 'Database connection failed' });
  }
});

app.get('/api/employees', async (_req, res) => {
  res.status(501).json({
    message: 'Implement employee listing with optional search and department filtering.'
  });
});

app.listen(port, () => {
  console.log(`Backend listening on http://localhost:${port}`);
});
