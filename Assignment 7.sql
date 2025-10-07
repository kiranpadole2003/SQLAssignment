USE net2net;

desc employee;


# 1
delimiter //

create procedure GetEmployeeById(in emp_id int)
begin
	select *
    from employee
    where id = emp_id;
end //

delimiter ;

call GetEmployeeById(5);

# 2
delimiter //
create procedure GetEmpCount(out n int)
begin
	select count(*) into n
    from employee;
end //

delimiter ;

call GetEmpCount(@m);

select @m; 


# 3
delimiter // 
create procedure Doubler(inout n int)
begin
	set n = n * 2;
end //

delimiter ;

set @m = 10;

call Doubler(@m);

select @m as "Double Value";
    
    
# 4
SHOW PROCEDURE STATUS LIKE 'G%';


USE STUDENTDB;

# 5

DELIMITER //
CREATE PROCEDURE CountStudent()
BEGIN
	DECLARE total INT;
    SELECT COUNT(*) INTO TOTAL FROM STUDENTS;
    SELECT CONCAT('Total Students : ', total) AS RESULT;
END //

DELIMITER ;
CALL CountStudent();

# 6
delimiter //
create procedure Odd_Even_Number(in n int)
begin
    if n % 2 = 0 then
		select concat(n, ' is even') as Result;
	else 
		select concat(n, ' is odd') as Result;
end if;
end //

delimiter ;

call Odd_Even_Number(15);

# 6
delimiter //
create procedure max_three(in a int, in b int, in c int)
begin
	declare max int;
    
    if a > b then
		if a > c then
			set max = a;
	    else
			set max = c;
		end if;
	else
		if b > c then
			set max = b;
		else
			set max = c;
		end if;
	end if;
    
    select concat('MAx of three is ', max) as Result;
end //

delimiter ;

#exercise 1
delimiter $$
create function getFactorial(n int)
returns int
deterministic
begin 
	declare f int default 1;
    declare i int default 1;
    
    while i <= n do
          set f = f * i;
          set i = i + 1;
	end while;
end $$
delimiter ;

select getFactorial(5);

#exercise 4
delimiter $$
create function isPalindrome(str varchar(50))
returns varchar(3)
deterministic
begin
	declare rstr varchar(50);
    
    set rstr = reverseString(str);
    
    if str = rstr then
		return 'YES';
	else
		return 'NO';
	end if;
end $$

delimiter ;

select isPalindrome('madam') as palindromeString;


# exercise 5
delimiter $$

create function capitalFirstLetter(str varchar(50))
returns varchar(50)
deterministic
begin
    declare s varchar(50);
    declare s1 char(1);
    declare s2 varchar(49);
    declare n int;

    set n = length(str);
    set s = lower(str);
    set s1 = substring(s, 1, 1);
    set s2 = substring(s, 2, n);

    return concat(upper(s1), s2);
end $$

delimiter ;

-- Test
select capitalFirstLetter('hello') as result;

# exercise 6
delimiter $$
create function numberOfWords(str varchar(50))
returns varchar(50)
deterministic
begin 
	declare s varchar(50);
    declare n int;
    declare n1 int;
    declare words int;
    
    set n = length(str);
    set s = replace(str, ' ', '');
    set n1 = length(s);
    set words = n - n1 + 1;
    
    return words;
end $$

delimiter ;

select numberOfWords('hello amit') as result;

# exercise gcd
delimiter $$
create function gcd(a int, b int)
returns int
deterministic
begin
	declare t int;
    declare x int;
    declare y int;
    
    set x = a;
    set y = b;
    
	while y <> 0 do
		set t = x % y;
        set x = y;
        set y = t;
	end while;
    
    return x;
end $$

delimiter ;

select gcd(a, b) as "GCD" from temp;

create table temp(a int, b int);
insert into temp (a, b) values
(21, 15),
(36, 21),
(56, 78),
(34, 25);


# Prime or not
delimiter $$
create function isPrimeOrNot(n int)
returns varchar(10)
deterministic
begin

	declare i int default 2;
    
    while i < n do
		if n % i = 0 then
			return 'No';
		end if;
        set i = i + 1;
	end while;
    
    return 'Yes';
end $$

delimiter ;
select isPrimeOrNot(7) as result;

select isPrimeOrNot(getAge(dob)) from students;

# Sum Of Digit
delimiter $$
create function sumOfDigits(n int)
returns int
deterministic
begin
	declare r int;
    declare sum int default 0;
	
    while n > 0 do
		set r = n % 10;
        set sum = sum + r;
        set  n = floor(n / 10);
	end while;
    
    return sum;
end $$

delimiter ;

select sumOFDigits(7668) as result;

# Reverse the digit
delimiter $$
create function ReverseDigits(n int)
returns int
deterministic
begin
	declare m int;
    declare s int default 0;
    declare r int;
    
    set m = n;
    
    while m <> 0 do
		set r = m % 10;
        set s = (s * 10) + r;
        set m = floor(m /10);
	end while;
    
    return s;
end $$
delimiter ;
select ReverseDigits(1234) as result;

    

    
    
create table student(
	id int auto_increment primary key,
    name varchar(50) not null,
    percentage float
);

create table student_log(
	log_id int auto_increment primary key,
    student_id int,
    action varchar(20),
    action_time timestamp default current_timestamp
);

delimiter //

create trigger student_insert_trg
after insert 
on student 
for each row
begin
	insert into student_log(student_id, action) values(new.id, 'INSERT');
end //

 delimiter ;
 
 insert into student(name, percentage) values('Ram Verma', 78);
 
 select * from student;
  select * from student_log;
           
insert into student(name, percentage) values('Laxman Jagtap', 67);


delimiter //

create trigger student_update_trg
before update
on student
for each row
begin
	set new.name = upper(new.name);
end //

delimiter ;

update student set name = 'ramesh joshi' where id = 1;


delimiter //

create trigger student_delete_trg
after delete
on student 
for each row
begin 
	insert into student_log(student_id, action) values(old.id, 'DELETE');
end //
delimiter ;
delete from student where id = 1;

show triggers;
