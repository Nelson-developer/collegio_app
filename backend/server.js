
const express = require('express');
const sqlite3 = require('sqlite3').verbose();
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Database connection
const dbPath = path.join(__dirname, 'students.db');
const db = new sqlite3.Database(dbPath, (err) => {
  if (err) {
    console.error('Database connection failed:', err.message);
  } else {
    console.log('SQLite database connected successfully!');
  }
});

// Create students table
db.run(`
  CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    course TEXT NOT NULL
  )
`, (err) => {
  if (err) {
    console.error('Table creation failed:', err.message);
  } else {
    console.log('Students table ready!');
  }
});

// HOME ROUTE
app.get('/', (req, res) => {
  res.json({ message: 'Collegio API is running!' });
});

// GET ALL STUDENTS
app.get('/students', (req, res) => {
  db.all('SELECT * FROM students', [], (err, rows) => {
    if (err) {
      return res.status(500).json({ error: err.message });
    }
    res.json(rows);
  });
});

// ADD STUDENT
app.post('/students', (req, res) => {
  const { name, email, course } = req.body;

  if (!name || !email || !course) {
    return res.status(400).json({
      error: 'All fields are required'
    });
  }

  db.run(
    'INSERT INTO students (name, email, course) VALUES (?, ?, ?)',
    [name, email, course],
    function (err) {
      if (err) {
        return res.status(500).json({ error: err.message });
      }

      res.status(201).json({
        id: this.lastID,
        name,
        email,
        course
      });
    }
  );
});

// UPDATE STUDENT
app.put('/students/:id', (req, res) => {
  const { name, email, course } = req.body;

  db.run(
    `UPDATE students
     SET name = ?, email = ?, course = ?
     WHERE id = ?`,
    [name, email, course, req.params.id],
    function (err) {
      if (err) {
        return res.status(500).json({ error: err.message });
      }

      if (this.changes === 0) {
        return res.status(404).json({ error: 'Student not found' });
      }

      res.json({ message: 'Student updated successfully' });
    }
  );
});

// PATCH STUDENT
app.patch('/students/:id', (req, res) => {
  const allowedFields = ['name', 'email', 'course'];
  const fields = Object.keys(req.body).filter(
    key => allowedFields.includes(key)
  );

  if (fields.length === 0) {
    return res.status(400).json({ error: 'No valid fields provided' });
  }

  const values = fields.map(field => req.body[field]);
  const sql = `UPDATE students SET ${fields.map(field => `${field} = ?`).join(', ')} WHERE id = ?`;

  db.run(sql, [...values, req.params.id], function (err) {
    if (err) {
      return res.status(500).json({ error: err.message });
    }

    if (this.changes === 0) {
      return res.status(404).json({ error: 'Student not found' });
    }

    res.json({ message: 'Student updated successfully' });
  });
});

// DELETE STUDENT
app.delete('/students/:id', (req, res) => {
  db.run(
    'DELETE FROM students WHERE id = ?',
    [req.params.id],
    function (err) {
      if (err) {
        return res.status(500).json({ error: err.message });
      }

      if (this.changes === 0) {
        return res.status(404).json({ error: 'Student not found' });
      }

      res.json({ message: 'Student deleted successfully' });
    }
  );
});

// START SERVER
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Collegio server running on port ${PORT}`);
});
