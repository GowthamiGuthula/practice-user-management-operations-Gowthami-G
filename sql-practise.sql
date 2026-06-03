-- In this practice, you will apply your knowledge of SQL to perform tasks that mirror
-- how developers manage and interact with user data in a real application.
-- You will use SQL to:
-- ● Insert new user data
-- ● Update existing records
-- ● Delete specific rows
-- ● Write SELECT queries with conditions, sorting, and limits
-- Use MySQL Workbench to complete each task and verify your results.
-- For your final product, your repo should include:
-- ● A file named sql-practice.sql containing all the SQL queries from this exercise.
-- ● Make sure all queries are commented and organized by task.
-- ● A brief README.md (2–3 sentences) describing what you practiced and what
-- you found most challenging.
-- Setup
-- Before you begin, create a new repository and do the following:
-- ● Ensure that you have created the testdb schema and the users table
-- following the lesson instructions.
-- ● Populate your users table using the INSERT script provided in the lesson.
-- You’ll be working with that data throughout this activity.
-- You can verify the setup by running:
-- 1
-- select * from users;


-- create a table as below 
-- id INT Attributes :PK, NN, UQ, AI description: A unique auto-incrementing ID for the user
-- username VARCHAR length :45  description :Username
-- firstName VARCHAR length :45  description :First Name
-- lastName VARCHAR length :45  description :Last Name
-- age INT description :   Age of the user

    create table users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(45) NOT NULL,
    firstName VARCHAR(45) NOT NULL,
    lastName VARCHAR(45) NOT NULL,
    age INT
);

INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);

-- Task 1: Insert New User Data
-- Insert a new user with the following details: username: 'newuser', firstName:
INSERT INTO users (username, firstName, lastName, age)
VALUES ('newuser', 'New', 'User', 30);

-- Task 2: Update Existing Records
-- Update the age of the user with username 'asmith' to 21.
UPDATE users
SET age = 21
WHERE username = 'asmith';  

-- Task 3: Delete Specific Rows
-- Delete the user with username 'fkim' from the users table.
DELETE FROM users
WHERE username = 'fkim';  
  
-- Task 4: Write SELECT Queries with Conditions, Sorting, and Limits
-- a) Select all users who are older than 25 years. 
SELECT * FROM users
WHERE age > 25;
-- b) Select the first 5 users sorted by age in descending order.
SELECT * FROM users 
ORDER BY age DESC
LIMIT 5;
-- c) Select all users whose last name is 'Lee' and sort them by first name in ascending order.
SELECT * FROM users
WHERE lastName = 'Lee'  
ORDER BY firstName ASC; 


