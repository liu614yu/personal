-- 实验一 初始化脚本：创建 user_lab 数据库、本机专用账户和 users 表
-- 说明：示例密码仅供本机实验使用，实际使用前请替换为自己的密码。
CREATE DATABASE IF NOT EXISTS user_lab CHARACTER SET utf8mb4;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED BY 'Lab_2026';
GRANT ALL PRIVILEGES ON user_lab.* TO 'labuser'@'localhost';
USE user_lab;
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);
