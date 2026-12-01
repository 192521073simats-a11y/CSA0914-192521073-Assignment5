CREATE DATABASE IF NOT EXISTS assignment5;
USE assignment5;

CREATE TABLE IF NOT EXISTS bus_pass (
  pass_id VARCHAR(20) PRIMARY KEY,
  register_no VARCHAR(30) NOT NULL,
  name VARCHAR(100) NOT NULL,
  route_no INT NOT NULL,
  boarding_stop VARCHAR(100),
  valid_until DATE,
  amount_paid DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS bus_pass_bench (
  pass_id VARCHAR(20) PRIMARY KEY,
  register_no VARCHAR(30),
  name VARCHAR(100),
  route_no INT,
  boarding_stop VARCHAR(100),
  valid_until DATE,
  amount_paid DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS student (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  department VARCHAR(50),
  year INT
);

CREATE TABLE IF NOT EXISTS wallet (
  id INT PRIMARY KEY,
  balance DECIMAL(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY,
  username VARCHAR(100) UNIQUE,
  password VARCHAR(255)
);
