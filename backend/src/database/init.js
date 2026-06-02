const { createTables } = require('./migrations');
const { seedDatabase } = require('./seeders');
const sequelize = require('../config/database');

async function initializeDatabase() {
  try {
    const isProd = process.env.NODE_ENV === 'production';
    console.log(`>>> KHOI TAO DATABASE TRONG MOI TRUONG: ${process.env.NODE_ENV}`);

    if (!isProd) {
      // 1. Tắt kiểm tra khóa ngoại (Dành cho MySQL/MariaDB)
      await sequelize.query('SET FOREIGN_KEY_CHECKS = 0');
      
      // 2. Ép buộc đồng bộ (Xóa cũ tạo mới)
      await sequelize.sync({ force: true });
      
      // 3. Bật lại kiểm tra khóa ngoại sau khi đã dọn dẹp xong
      await sequelize.query('SET FOREIGN_KEY_CHECKS = 1');
      
      // 4. Chèn dữ liệu mẫu (Tạo user admin)
      await seedDatabase();
      console.log('Database tables created and seeded for Development');
    } else {
      // Trên Production chỉ dùng alter để không mất dữ liệu
      await sequelize.sync({ alter: true });
    }
    console.log('Database connected successfully');
  } catch (error) {
    // Đảm bảo luôn bật lại khóa ngoại nếu có lỗi xảy ra giữa chừng để bảo vệ DB
    await sequelize.query('SET FOREIGN_KEY_CHECKS = 1');
    console.error('Database initialization failed:', error);
    process.exit(1);
  }
}

module.exports = { initializeDatabase };