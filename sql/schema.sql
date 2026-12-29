CREATE DATABASE IF NOT EXISTS hms_db CHARACTER SET utf8mb4;
USE hms_db;

-- account_id 1 is the admin. Every other account is a receptionist.
CREATE TABLE user_account (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    phonenumber VARCHAR(30) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    nationality VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    emailaddress VARCHAR(200) NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE rooms (
    roomNumber INT PRIMARY KEY,
    type VARCHAR(30) NOT NULL,
    status VARCHAR(30) NOT NULL,
    price DOUBLE NOT NULL
);

CREATE TABLE customer (
    idcustomer INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    total DOUBLE NOT NULL,
    phoneNumber VARCHAR(30) NOT NULL,
    email VARCHAR(200) NOT NULL,
    checkin DATE NOT NULL,
    checkout DATE NOT NULL
);

-- Guests who are staying now. A row is removed at check-out.
CREATE TABLE guest (
    idcustomer INT AUTO_INCREMENT PRIMARY KEY,
    room INT NOT NULL,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    total DOUBLE NOT NULL,
    phoneNumber VARCHAR(30) NOT NULL,
    email VARCHAR(200) NOT NULL,
    checkin DATE NOT NULL,
    checkout DATE NOT NULL,
    FOREIGN KEY (room) REFERENCES rooms (roomNumber)
);

CREATE TABLE payment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    currentpayment DOUBLE NOT NULL,
    datee DATE NOT NULL
);

-- First sign-in: admin / change-me-now. Change the password from the app straight away.
INSERT INTO user_account VALUES
    (1, 'Hotel', 'Admin', '-', '-', '-', 'admin', 'admin@example.com', '600000:0aLZ2pheoNVMKxrBc4fm9Q==:dhh/XTxEpq+tYBQDDsD00IzqXW/E+irQhdbk74U40As=');

INSERT INTO rooms VALUES
    (101, 'Single Room', 'Available', 1200),
    (102, 'Double Room', 'Available', 1900),
    (201, 'Quad Room', 'Available', 2800),
    (301, 'Suite', 'Available', 4500);
