import express from 'express'
import { openDb } from './db.js'
import { validateArmyQuery } from './queries.js'

const app = express()
const port = 3000

// Simple API endpoint
app.get('/api/validateArmy', async (req, res) => {
  try {
    const db = await openDb()
    const rows = await db.all(validateArmyQuery) // run the query
    res.json(rows) // return JSON to client
  } catch (err) {
    console.error(err)
    res.status(500).json({ error: 'Database error' })
  }
})

app.listen(port, () => {
  console.log(`Server running at http://localhost:${port}`)
})
