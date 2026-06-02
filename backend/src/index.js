require('dotenv').config();
const express = require('express');
const client = require('prom-client');
const path = require('path');
// const fs = require('fs');
const sequelize = require('./config/database');
const { initializeDatabase } = require('./database/init'); 

// // Ensure data directory exists
// const dataDir = path.join(__dirname, '../data');
// if (!fs.existsSync(dataDir)) fs.mkdirSync(dataDir, { recursive: true });

const app = express();
const register = new client.Registry();
client.collectDefaultMetrics({ register });

const httpRequestCounter = new client.Counter({
  name: 'http_requests_total',
  help: 'Tổng số lượng HTTP requests mà Backend đã xử lý',
  labelNames: ['method', 'route', 'status_code']
});
register.registerMetric(httpRequestCounter);

// Middleware bắn Log cho Loki và đếm Request cho Prometheus
app.use((req, res, next) => {
  const start = Date.now();
  res.on('finish', () => {
    const duration = Date.now() - start;
    console.log(`[ACCESS] ${req.method} ${req.path} - Status: ${res.statusCode} - ${duration}ms`); // LOKI LOG
    httpRequestCounter.inc({
      method: req.method,
      route: req.path,
      status_code: res.statusCode
    }); // PROMETHEUS METRIC
  });
  next();
});

// Endpoint cho Prometheus vào lấy số liệu
app.get('/metrics', async (req, res) => {
  res.set('Content-Type', register.contentType);
  res.end(await register.metrics());
});

app.use(express.json());
// cookie parser for refresh token cookies
const cookieParser = require('cookie-parser');
app.use(cookieParser());

// Security middleware (helmet, cors, rate-limit)
const security = require('./middleware/security');
security(app);

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/articles', require('./routes/articles'));
app.use('/api/user', require('./routes/user'));
app.use('/api/admin', require('./routes/admin'));
app.use('/api/rss', require('./routes/rss'));
app.use('/api/recommendations', require('./routes/recommendations'));
app.use('/api/blogs', require('./routes/blogs'));
app.use('/api/misc', require('./routes/misc'));
app.use('/api/settings', require('./routes/settings'));

app.get('/', (req, res) => res.json({ message: 'News backend running' }));

const PORT = process.env.PORT || 3000;

async function start() {
  try {
    console.log(`>>> ĐANG CHẠY TRÊN MÔI TRƯỜNG: ${process.env.NODE_ENV}`);

    await initializeDatabase();

    // Import models to register with sequelize
    require('./models/user');
    require('./models/article');

    await sequelize.sync({ alter: false });
    app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
  } catch (err) {
    console.error('Failed to start server', err);
    process.exit(1);
  }
}

start();
//test
