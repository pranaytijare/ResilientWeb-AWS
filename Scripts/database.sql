CREATE DATABASE IF NOT EXISTS projectdb;

USE projectdb;

CREATE TABLE IF NOT EXISTS project_test (
    id INT PRIMARY KEY,
    message VARCHAR(255) NOT NULL
);

INSERT INTO project_test (id, message)
VALUES (1, 'AWS Project Successful');


