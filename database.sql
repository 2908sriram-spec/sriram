CREATE DATABASE IF NOT EXISTS ipl;
USE ipl;

CREATE TABLE IF NOT EXISTS players (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    base_price DECIMAL(10,2) NOT NULL
);

-- Optional: Insert some dummy data
INSERT INTO players (name, role, base_price) VALUES ('MS Dhoni', 'Wicketkeeper', 12.00);
INSERT INTO players (name, role, base_price) VALUES ('Virat Kohli', 'Batsman', 15.00);

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL
);

INSERT IGNORE INTO users (username, password) VALUES ('admin', 'admin123');
