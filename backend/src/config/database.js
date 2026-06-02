const { Sequelize } = require('sequelize');

// Đọc thông tin từ biến môi trường do Kubernetes (ArgoCD/KeyVault) bơm vào
const dbName = process.env.DB_NAME || 'news_app_db';
const dbUser = process.env.DB_USER || 'root';
const dbPassword = process.env.DB_PASSWORD || '';
const dbHost = process.env.DB_HOST || 'localhost';
const dbPort = process.env.DB_PORT || 3306;

const sequelize = new Sequelize(dbName, dbUser, dbPassword, {
  host: dbHost,
  port: dbPort,
  dialect: 'mysql', // Đã đổi từ sqlite sang mysql
  logging: process.env.NODE_ENV !== 'production' ? console.log : false, // Tắt log SQL trên Prod cho nhẹ máy
  
  // Cấu hình bắt buộc cho Cloud Database (như Azure MySQL)
  dialectOptions: {
    ssl: {
      require: true,
      rejectUnauthorized: false // Bắt buộc để kết nối Azure MySQL Flexible Server
    }
  },

  // Cấu hình Connection Pool để ứng dụng chịu tải cao (High Performance)
  pool: {
    max: 10,
    min: 0,
    acquire: 30000,
    idle: 10000
  }
});

module.exports = sequelize;