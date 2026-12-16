
import Database from 'better-sqlite3'
import { readFileSync } from 'node:fs'

const db = new Database(':memory:')

try {
  const migration = readFileSync(
    '../database/migrations/0001_initial_schema.sql',
    'utf8'
  )

  db.exec(migration)

  const tables = db.prepare(`
    SELECT name
    FROM sqlite_master
    WHERE type = 'table'
    ORDER BY name
  `).all()

  console.log('OLUŞTURULAN TABLOLAR:')

  for (const table of tables) {
    console.log(`- ${table.name}`)
  }

  console.log(`\nToplam tablo: ${tables.length}`)
  console.log('VERİTABANI TESTİ BAŞARILI')
} catch (error) {
  console.error('VERİTABANI TESTİ BAŞARISIZ:', error.message)
  process.exitCode = 1
} finally {
  db.close()
}
