CREATE DATABASE IF NOT EXISTS doctor_db;
USE doctor_db;

CREATE TABLE IF NOT EXISTS doctors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialist VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

INSERT INTO doctors (name, specialist, email, city, country) VALUES
('Dr. Arun Kumar', 'Cardiologist', 'arun@example.com', 'Hyderabad', 'India'),
('Dr. Priya Sharma', 'Dermatologist', 'priya@example.com', 'Vijayawada', 'India');
