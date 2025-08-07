-- 1. Create a sample table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100) DEFAULT 'not_provided@example.com',
    grade VARCHAR(2)
);

-- 2. Insert data into the table
INSERT INTO Students (student_id, name, age, email, grade) VALUES
(1, 'Alice', 20, 'alice@example.com', 'A'),
(2, 'Bob', NULL, NULL, 'B'),
(3, 'Charlie', 22, 'charlie@example.com', NULL),
(4, 'David', 21, 'david@example.com', 'C'),
(5, 'Eve', NULL, NULL, NULL);

-- 3. Update records: fill missing age and grade
UPDATE Students
SET age = 19
WHERE name = 'Bob';

UPDATE Students
SET grade = 'B'
WHERE grade IS NULL;

-- 4. Update NULL email to default
UPDATE Students
SET email = 'not_provided@example.com'
WHERE email IS NULL;

-- 5. Delete records with no age (still NULL after update)
DELETE FROM Students
WHERE age IS NULL;

-- 6. View final table
SELECT * FROM Students;
