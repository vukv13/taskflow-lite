-- TaskFlow Lite: import ovog fajla (npr. mysql -u root < api/database.sql)
CREATE DATABASE IF NOT EXISTS euroskills_tracker
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE euroskills_tracker;

CREATE TABLE IF NOT EXISTS tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT NOT NULL,
  category VARCHAR(20) NOT NULL,
  priority VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'U toku',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB AUTO_INCREMENT=1000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
