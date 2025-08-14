

/* FIRST ASSIGNMENT*/

CREATE TABLE Employee(
    EmployeeId int auto_increment primary key,
    Fname varchar(50),
    Lname varchar(50),
    Email varchar(50),
    PhoneNo varchar(50),
    City varchar(50),
    Designation varchar(50)
);
CREATE TABLE Customer(
    CustomerId int auto_increment primary key,
    Fname varchar(50),
    Lname varchar(50),
    Email varchar(50),
    PhoneNo varchar(50),
    City varchar(50),
    Designation varchar(50)
);

INSERT INTO Employee(Fname,Lname,Email,PhoneNo,City,Designation) VALUES
('Ethan','Moganedi','sina@gmail.com','0721234567','MarbleHall','Manager'),
('Mary','Nchaba','mary@gmail.com','0721239874','polokwane','Superviser'),
('Thabo','Keakana','thabo@gmail.com','0821234567','Pretoria','Owner'),
('Mosa','Brad','mosa@gmail.com','0781234567','Pretoria','Cashier'),
('John','Paul','john@gmail.com','0828529637','JHB','General Manager'),
('Bradley','Bucker','brad@gmail.com','0784156789','Polokwane','Cashier'),
('Moses','Robert','moses@gmail.com','0811234567','Pretoria','Supervisor'),
('Kim','Buck','kim@gmail.com','0741526345','JHB','Cleaner'),
('Donald','Mark','donald@gmail.com','0748596231','PTA','Security'),
('Peter','Peterson','pater@gmail.com','0821456897','MarbleHall','Cleaner'),
('Don','Pedro','don@gmail.com','0125498756','WhiteRiver','Security'),
('Emily','Carter','emily@gmail.com','0714785963','Polowane','Manager'),
('James','Thomson','james@gmail.com','0154258697','Polokwane','Cleaner'),
('Sophia','Ramirez','sophia@gmail.com','0121234567','PTA','Secretary'),
('Liam','Nguyen','liam@gmail.com','0791234567','MiddleBurg','Security'),
('Noah','Johnson','noah@gmail.com','079854163','CapeTown','Engineer'),
('Ava','Kim','ava@gmail.com','0714752312','Durban','Cahier'),
('Benjamin','Lee','benja@gmail.com','0134567891','MiddleBurg','Superviser'),
('Isabella','Martinez','isabel@gmail.com','0841257896','Pietermarisburg','Co-Owner'),
('Sina','Walker','ethan@gmail.com','0713614852','PTA','Security');

INSERT INTO Customer(Fname,Lname,Email,PhoneNo,City,Designation) VALUES
('Ethan','Moganedi','sina@gmail.com','0721234567','MarbleHall','Customer1'),
('Mary','Nchaba','mary@gmail.com','0721239874','polokwane','Customer2'),
('Thabo','Keakana','thabo@gmail.com','0821234567','Pretoria','Customer3'),
('Mosa','Brad','mosa@gmail.com','0781234567','Pretoria','Customer4'),
('John','Paul','john@gmail.com','0828529637','JHB','Customer5'),
('Bradley','Bucker','brad@gmail.com','0784156789','Polokwane','Customer6'),
('Moses','Robert','moses@gmail.com','0811234567','Pretoria','Customer7'),
('Kim','Buck','kim@gmail.com','0741526345','JHB','Customer8'),
('Donald','Mark','donald@gmail.com','0748596231','PTA','Customer9'),
('Peter','Peterson','pater@gmail.com','0821456897','MarbleHall','Customer10'),
('Don','Pedro','don@gmail.com','0125498756','WhiteRiver','Customer11'),
('Emily','Carter','emily@gmail.com','0714785963','Polowane','Customer12'),
('James','Thomson','james@gmail.com','0154258697','Polokwane','Customer13'),
('Sophia','Ramirez','sophia@gmail.com','0121234567','PTA','Customer14'),
('Liam','Nguyen','liam@gmail.com','0791234567','MiddleBurg','Customer15'),
('Noah','Johnson','noah@gmail.com','079854163','CapeTown','Customer16'),
('Ava','Kim','ava@gmail.com','0714752312','Durban','Customer17'),
('Benjamin','Lee','benja@gmail.com','0134567891','MiddleBurg','Customer18'),
('Isabella','Martinez','isabel@gmail.com','0841257896','Pietermarisburg','Customer19'),
('Sina','Walker','ethan@gmail.com','0713614852','PTA','Customer20');

sudo msql -u root -p
SHOW DATABASES;
USE Databese_name;



SELECT * FROM Customer WHERE City = 'PTA';

SELECT * FROM Customer ORDER BY CustomerId ASC;

SELECT Fname,Lname FROM Customer;

SELECT * FROM Customer LIMIT 10;

UPDATE Customer SET Fname='Collet' WHERE CustomerId = 2000;

DELETE FROM Customer WHERE CustomerId = 1992;

DESC Customer;

update activity_logs set user_id = 1 where log_id = 5;