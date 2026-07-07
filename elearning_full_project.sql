-- E-Learning Database Project

CREATE DATABASE elearning_db;
USE elearning_db;

CREATE TABLE learners (
    learner_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY AUTO_INCREMENT,
    learner_id INT,
    course_id INT,
    quantity INT,
    purchase_date DATE,
    FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO learners (full_name, country) VALUES
('Arun Kumar', 'India'),
('John Smith', 'USA'),
('Priya Sharma', 'India'),
('Ali Khan', 'UAE'),
('Sara Lee', 'UK');

INSERT INTO courses (course_name, category, unit_price) VALUES
('SQL Basics', 'Database', 1000),
('Python for Data Science', 'Programming', 2000),
('Power BI', 'Analytics', 1500),
('Excel Advanced', 'Analytics', 1200),
('Web Development', 'Programming', 2500);

INSERT INTO purchases (learner_id, course_id, quantity, purchase_date) VALUES
(1,1,1,'2024-01-10'),
(1,2,1,'2024-01-12'),
(2,3,2,'2024-01-15'),
(3,1,1,'2024-01-18'),
(3,4,1,'2024-01-20'),
(4,5,1,'2024-01-22'),
(5,2,2,'2024-01-25');

-- Queries

SELECT 
    l.full_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
ORDER BY total_amount DESC;

SELECT 
    l.full_name,
    l.country,
    FORMAT(SUM(p.quantity * c.unit_price),2) AS total_spent
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.full_name, l.country
ORDER BY total_spent DESC;

SELECT 
    c.course_name,
    SUM(p.quantity) AS total_sold
FROM purchases p
JOIN courses c ON p.course_id = c.course_id
GROUP BY c.course_name
ORDER BY total_sold DESC
LIMIT 3;

SELECT 
    c.category,
    FORMAT(SUM(p.quantity * c.unit_price),2) AS total_revenue,
    COUNT(DISTINCT p.learner_id) AS unique_learners
FROM purchases p
JOIN courses c ON p.course_id = c.course_id
GROUP BY c.category;

SELECT 
    l.full_name
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.full_name
HAVING COUNT(DISTINCT c.category) > 1;

SELECT 
    c.course_name
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;
