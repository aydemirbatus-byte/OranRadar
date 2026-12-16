
import express from 'express'
import cors from 'cors'
import dotenv from 'dotenv'

dotenv.config()

const app = express()
const PORT = process.env.PORT || 3000

app.use(cors())
app.use(express.json())

app.get('/', (_req, res) => {
  res.json({
    name: 'OranRadar API',
    version: '0.1.0',
    status: 'running',
    description: 'Football Data Collection and Statistical Analysis API'
  })
})

app.get('/api/health', (_req, res) => {
  res.json({
    success: true,
    message: 'OranRadar API is healthy',
    timestamp: new Date().toISOString()
  })
})

app.listen(PORT, () => {
  console.log(`OranRadar API running at http://localhost:${PORT}`)
})
