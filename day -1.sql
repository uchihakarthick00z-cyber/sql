
USE studentDB;
SELECT * FROM students;
SELECT name,department FROM students;
SELECT name FROM students WHERE age > 18;
SELECT name FROM students WHERE department = 'ECE';
UPDATE students SET age = 20 WHERE ID = 737626226;
DELETE  FROM students WHERE ID = 737626227;
SELECT * FROM students ORDER BY age ASC;
SELECT DISTINCT department FROM students;
SELECT COUNT(*) FROM students;
