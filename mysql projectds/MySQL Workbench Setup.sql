CREATE DATABASE School;
USE School;
CREATE TABLE student(id INT auto_increment PRIMARY KEY, name VARCHAR(25),class VARCHAR(25));
INSERT INTO student(name,class) VALUES('Ali' , 'fourth');
INSERT INTO student(name,class) VALUES('Haya' , 'fourth');
INSERT INTO student(name,class) VALUES('Ola' , 'Frirst');
INSERT INTO student(name,class) VALUES('Omar' , 'Third');
SELECT * FROM student;
UPDATE student SET name = "Heba" WHERE id = 1;
DELETE FROM student WHERE id = 1;

