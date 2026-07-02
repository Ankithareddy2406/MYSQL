drop database student_details;
create database student_details;
use student_details;
create table students(id int primary key, name varchar(30) not null);
desc students;

ALTER TABLE students
ADD COLUMN marks INT;

ALTER TABLE students
ADD COLUMN address VARCHAR(20);

ALTER TABLE students
ADD COLUMN age INT  CHECK(age>18);

ALTER TABLE students
MODIFY COLUMN marks BIGINT;

ALTER TABLE students
MODIFY COLUMN marks BIGINT NOT NULL;

ALTER TABLE students
ADD COLUMN place VARCHAR(20) NOT NULL;

ALTER TABLE students
RENAME COLUMN name TO s_name;

rename table students to stu;

ALTER TABLE stu
DROP COLUMN age;
SELECT * FROM stu;

CREATE TABLE department(dept_id INT PRIMARY KEY , dept_name VARCHAR(20) NOT NULL);

ALTER TABLE stu
ADD dept_id INT,
ADD FOREIGN KEY (dept_id)
REFERENCES department(dept_id);

desc stu;
ALTER TABLE stu
DROP PRIMARY KEY;




ALTER TABLE stu
DROP FOREIGN KEY stu_ibfk_1;

SHOW CREATE TABLE stu ;

ALTER TABLE stu
ADD COLUMN aadhar_id INT UNIQUE;
ALTER TABLE stu
DROP INDEX aadhar_id ;

ALTER TABLE stu
ADD COLUMN age  INT CHECK(age>18);
ALTER TABLE stu
DROP  CHECK stu_chk_1;

ALTER TABLE stu
ADD COLUMN state VARCHAR(20) DEFAULT " telangana" ;
ALTER TABLE stu
ALTER COLUMN state DROP DEFAULT ;

ALTER TABLE stu
MODIFY COLUMN marks BIGINT NULL ;

ALTER TABLE stu
MODIFY COLUMN place VARCHAR (20) NULL;
INSERT INTO stu VALUES(1, "anki", 100, "nzb","armoor", 101, 98345, 22, "default ");


SELECT * FROM stu;

TRUNCATE TABLE stu;

DROP TABLE stu;
DROP DATABASE student_details;





