import express from 'express'
import { getHQ, getTroops, getElites } from './db' // adjust path

const app = express()
const port = 3000

app.get('/api/hq', (req, res) => {
  res.json(getHQ())
})

app.get('/api/troops', (req, res) => {
  res.json(getTroops())
})

app.get('/api/elites', (req, res) => {
  res.json(getElites())
})

app.listen(port, () => console.log(`Server running on ${port}`))
