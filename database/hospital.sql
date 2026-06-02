-- BookMyDoctor database schema
-- Run: mysql -u root -p < database/hospital.sql

CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

CREATE TABLE IF NOT EXISTS specialist (
  id INT AUTO_INCREMENT PRIMARY KEY,
  specialist_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS user_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS doctor (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fullName VARCHAR(100) NOT NULL,
  dateOfBirth VARCHAR(20),
  qualification VARCHAR(100),
  specialist VARCHAR(100),
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(20),
  password VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS appointment (
  id INT AUTO_INCREMENT PRIMARY KEY,
  userId INT NOT NULL,
  fullName VARCHAR(100) NOT NULL,
  gender VARCHAR(20),
  age VARCHAR(10),
  appointmentDate VARCHAR(30),
  email VARCHAR(100),
  phone VARCHAR(20),
  diseases VARCHAR(255),
  doctorId INT NOT NULL,
  address VARCHAR(255),
  status VARCHAR(500) DEFAULT 'Pending',
  FOREIGN KEY (userId) REFERENCES user_details(id) ON DELETE CASCADE,
  FOREIGN KEY (doctorId) REFERENCES doctor(id) ON DELETE CASCADE
);
