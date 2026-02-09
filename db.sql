-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS file_management;

-- Use the created database
USE file_management;
-- Create or replace the table to store uploaded files (columns match PHP code)
DROP TABLE IF EXISTS uploaded_files;
CREATE TABLE uploaded_files (
	id INT AUTO_INCREMENT PRIMARY KEY,
	file_name VARCHAR(255) NOT NULL,
	file_type VARCHAR(100) DEFAULT NULL,
	file_size BIGINT DEFAULT NULL,
	file_path VARCHAR(500) DEFAULT NULL,
	status ENUM('active', 'deleted', 'failed') NOT NULL DEFAULT 'active',
	uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
