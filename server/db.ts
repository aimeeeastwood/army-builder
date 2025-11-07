import sqlite3 from 'sqlite3'
import path from 'path'

const dbPath = (name: string) => path.join('../sqlite', name)

export const getHQ = (): Promise<any[]> => {
  const db = new sqlite3.Database(dbPath('OFN.db'))
  return new Promise((resolve, reject) => {
    db.all('SELECT * FROM hq', (err, rows) => {
      if (err) reject(err)
      else resolve(rows)
      db.close()
    })
  })
}

export const getTroops = (): Promise<any[]> => {
  const db = new sqlite3.Database(dbPath('OFN.db'))
  return new Promise((resolve, reject) => {
    db.all('SELECT * FROM troops', (err, rows) => {
      if (err) reject(err)
      else resolve(rows)
      db.close()
    })
  })
}

export const getElites = (): Promise<any[]> => {
  const db = new sqlite3.Database(dbPath('OFN.db'))
  return new Promise((resolve, reject) => {
    db.all('SELECT * FROM elites', (err, rows) => {
      if (err) reject(err)
      else resolve(rows)
      db.close()
    })
  })
}
