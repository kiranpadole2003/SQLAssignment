CREATE DATABASE EMPDB;

USE EMPDB;

CREATE TABLE DEPARTMENT(
	DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(50)
);

INSERT INTO DEPARTMENT VALUES(10, 'HR'), (20, 'IT'), 
(30, 'FINANCE');

CREATE TABLE EMPLOYEE(
ID INT PRIMARY KEY,
NAME VARCHAR(100),
DEPT_ID INT
);

INSERT INTO EMPLOYEE (ID, NAME, DEPT_ID) 
VALUES
  (1, 'ARJUN', 10),
  (2, 'BALRAM', 20),
  (3, 'CHAITANYA', 10),
  (4, 'DAMODAR', NULL);

SELECT * FROM DEPARTMENT;
SELECT * FROM EMPLOYEE;

SELECT ID, NAME, DEPT_NAME
FROM EMPLOYEE
INNER JOIN DEPARTMENT ON EMPLOYEE.DEPT_ID = DEPARTMENT.DEPT_ID;

SELECT ID, NAME, DEPT_NAME
FROM EMPLOYEE
CROSS JOIN DEPARTMENT;

SELECT *
FROM EMPLOYEE, DEPARTMENT
WHERE EMPLOYEE.DEPT_ID = DEPARTMENT.DEPT_ID;

create table student(
	stud_id int auto_increment primary key,
    stud_name varchar(255) not null,
    grade char(1)
    );
    
insert into student(stud_name, grade) values('Ram Verma', 'A'),
('Seeta Das', 'B'),
('Laxman Joshi', 'A'),
('Chaitanya Prabhu', 'C'),
('Gopal Kale', 'D'),
('Meera Kumar', 'C');

select stud_id, stud_name, grade, case grade
									when 'A' then 'Excellent'
                                    when 'B' then 'Good'
                                    when 'C' then 'Average'
                                    when 'D' then 'Poor'
								 end as remarks
from student;


select stud_id, stud_name, grade, if(grade = 'A', 'Excellent', 
												if(grade = 'B', 'Good',
                                                         if(grade = 'C', 'Average', 'Poor'))) as remark
from student;



delimiter $$

create function fullName(fname varchar(50), mname varchar(50), lname varchar(50))
returns varchar(150)
deterministic
begin
	return concat(fname, ' ',substring(mname, 1, 1), '. ', lname);
end $$

delimiter ;

select fullName('Kiran', 'Uddhav', 'Padole') as "Full Name";

create table students(
	id int auto_increment primary key,
    fname varchar(50),
    mname varchar(50),
    lname varchar(50),
    dob date
);
    
insert into students(fname, mname, lname, dob) values
('Narendra', 'Damodardas', 'Modi', '1967-09-17'),
('Monhandas', 'Karmanchand', 'Gandi', '1901-10-02'),
('Ajit', 'Jairam', 'More', '1977-03-24'),
('Kiran', 'Uddhav', 'Padole', '2003-01-29');

select fullName(fname, mname, lname) as "FUll Name" from students;


delimiter $$

create function getAge(birthDate date)
returns int
deterministic
begin
	return year(curdate()) - year(birthDate);
end $$

delimiter ;

select getAge(dob) as "No Of Year old" from students;


DELIMITER $$

CREATE FUNCTION getFactorial(n INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE result INT DEFAULT 1;
    DECLARE i INT DEFAULT 1;

    WHILE i <= n DO
        SET result = result * i;
        SET i = i + 1;
    END WHILE;

    RETURN result;
END$$

DELIMITER ;

select getFactorial(5);


delimiter //
create procedure printEmployeeNames()
begin
	declare done int default FALSE;
    declare emp_name varchar(50);
    declare emp_sal float;
    declare emp_cur cursor for select name, salary from employee;
    declare continue handler for not found set done = true;
    
    open emp_cur;
    read_loop: loop
		fetch emp_cur into emp_name, emp_sal;
        
        if done then
			leave read_loop;
        end if;
        
        select emp_name, emp_sal;
	end loop;
    
    close emp_cur;
end //

delimiter ;

call printEmployeeNames();






	








                                    


