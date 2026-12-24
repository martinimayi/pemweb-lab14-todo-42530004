CREATE DATABASE IF NOT EXISTS db_todo_lab14;
USE db_todo_lab14;

CREATE TABLE IF NOT EXISTS tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  category ENUM('Kuliah', 'Praktikum', 'Proyek UAS', 'Pribadi') NOT NULL DEFAULT 'Kuliah',
  priority ENUM('Tinggi', 'Sedang', 'Rendah') NOT NULL DEFAULT 'Sedang',
  due_date DATE NULL,
  is_done TINYINT(1) NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tasks (title, category, priority, due_date, is_done) VALUES
('Menyelesaikan Endpoint REST API Express', 'Proyek UAS', 'Tinggi', '2026-12-23', 0),
('Membaca Ulang Materi Event Loop Promise', 'Kuliah', 'Sedang', '2026-12-21', 1),
('Merapikan Validasi Regex Formulir Frontend', 'Praktikum', 'Rendah', '2026-12-25', 0);