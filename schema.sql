-- ================================================================
--  QuizApp — Complete Database Setup
--  Run this ONCE in MySQL Workbench or terminal before first launch.
--  Command:  mysql -u root -p < schema.sql
-- ================================================================

CREATE DATABASE IF NOT EXISTS quizdb;
USE quizdb;

-- ── Tables ───────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS users (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(50)  NOT NULL
);

CREATE TABLE IF NOT EXISTS questions (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    question     TEXT         NOT NULL,
    option1      VARCHAR(100) NOT NULL,
    option2      VARCHAR(100) NOT NULL,
    option3      VARCHAR(100) NOT NULL,
    option4      VARCHAR(100) NOT NULL,
    correctIndex INT          NOT NULL   -- 1-based  (1=option1, 2=option2, …)
);

CREATE TABLE IF NOT EXISTS results (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(50) NOT NULL,
    score      INT         NOT NULL,
    taken_at   TIMESTAMP   DEFAULT CURRENT_TIMESTAMP
);

-- ── Sample Login User ────────────────────────────────────────────
--   Username : admin
--   Password : admin123

INSERT INTO users (username, password)
VALUES ('admin', 'admin123')
ON DUPLICATE KEY UPDATE password = VALUES(password);

-- ── Sample Questions ─────────────────────────────────────────────

INSERT INTO questions (question, option1, option2, option3, option4, correctIndex) VALUES

-- Java OOP
('Which keyword is used to inherit a class in Java?',
 'implements', 'extends', 'inherits', 'super', 2),

('Which access modifier makes a member accessible only within its own class?',
 'public', 'protected', 'private', 'default', 3),

('What is the correct way to create an object in Java?',
 'MyClass obj = MyClass();', 'MyClass obj = new MyClass();',
 'new MyClass obj;',         'object obj = new MyClass();', 2),

('Which of the following is NOT a primitive type in Java?',
 'int', 'boolean', 'String', 'char', 3),

('What does JVM stand for?',
 'Java Virtual Machine', 'Java Value Model',
 'Java Verified Module',  'Just Virtual Machine', 1),

-- Java Collections
('Which collection does NOT allow duplicate elements?',
 'ArrayList', 'LinkedList', 'HashSet', 'Vector', 3),

('What is the default initial capacity of an ArrayList in Java?',
 '5', '8', '10', '16', 3),

-- OOP Concepts
('Which OOP concept allows a class to have multiple methods with the same name?',
 'Inheritance', 'Encapsulation', 'Polymorphism', 'Abstraction', 3),

('An abstract class in Java ___.',
 'Can be instantiated directly',
 'Cannot have any concrete methods',
 'Cannot be instantiated directly',
 'Must implement all interfaces', 3),

-- Database
('What is the default port number for MySQL?',
 '1433', '5432', '3306', '27017', 3),

('Which SQL statement is used to retrieve data?',
 'GET', 'FETCH', 'SELECT', 'PULL', 3),

('Which SQL keyword removes duplicate rows from a result set?',
 'UNIQUE', 'DISTINCT', 'DIFFERENT', 'FILTER', 2),

-- General Java
('What is the size of an int in Java?',
 '1 byte', '2 bytes', '4 bytes', '8 bytes', 3),

('Which method is the entry point of a Java application?',
 'start()', 'run()', 'init()', 'main()', 4),

('What does the "final" keyword do to a variable in Java?',
 'Makes it private',
 'Prevents it from being changed after assignment',
 'Makes it static',
 'Allocates extra memory', 2);
