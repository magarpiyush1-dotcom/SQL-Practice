CREATE DATABASE Practice;

USE Practice;

-- Display 10 records for Department and Employee

CREATE TABLE Department(
	Dept_ID int primary key,
    Dept_Name varchar(100)
);

CREATE TABLE Employee(
	Emp_ID int primary key,
    Emp_Name varchar(100),
    Emp_Email varchar(200) unique,
    Emp_Phone varchar(10) unique,
    Designation varchar(200),
    Dept_ID int, foreign key (Dept_ID) references Department(Dept_ID)
);

INSERT INTO Department(Dept_ID,Dept_Name)
VALUES(101,"HR"),
	  (102,"IT"),
      (103,"Sale"),
      (104,"Marketing"),
      (105,"Operations"),
      (106,"Finance & Accounting"),
      (107,"Administration"),
      (108,"Customer Report"),
      (109,"Production & Manufacturing"),
      (110,"Research & Development");
      
SELECT * FROM Department;
      
INSERT INTO Employee(Emp_ID,Emp_Name,Emp_Email,Emp_Phone,Designation,Dept_ID)
VALUES(1001,"Piyush","magarpiyush@gamil.com","9028959823","HR Executive",101),
	  (1002,"Deep","deepshalke@gamil.com","9028959824","Software Development",102),
      (1003,"Harsh","harshjadhav@gamil.com","9028959825","Sale Executive",103),
      (1004,"Ishwar","jeughaleishwar@gamil.com","9028959826","Marketing Executing",104),
      (1005,"Karan","kusharekaran@gamil.com","9028959827","Manager",105),
      (1006,"Om","ombiwalkar@gamil.com","9028959828","Accountant",106),
      (1007,"Ajay","ajayjadhav@gamil.com","9028959829","Administrative Officer",107),
      (1008,"Ketan","ketanmagar@gamil.com","9028959830","Cutomer support Executive",108),
      (1009,"Shreyas","dengleshreyas@gamil.com","9028959831","Production Supervisor",109),
      (1010,"Ajinkya","nikaleajinkya@gamil.com","9028959832","Research Analyst",110);
      
SELECT * FROM Employee;

-- Create 5 Tables and each table used Primary Key,forign key, not null, unique, check , default. Tables base on Bank

CREATE TABLE Customer(
	Customer_ID bigint primary key,
    Name Varchar(30) unique,
    Age int not null,
    Address varchar(255) default 'Pune',
    check (Age>=18)
);

INSERT INTO Customer
(Customer_ID, Name, Age, Address)
VALUES
(101, 'Piyush', 22, 'Niphad'),
(102, 'Deep', 23, 'Nashik'),
(103, 'Harsh', 24, 'Satara'),
(104, 'Prasad', 25, 'Pune'),
(105, 'Karan', 21, 'Mumbai');

-- For checking default constraint work right or wrong when we not enter any value in address they automatically insert 'Pune'
INSERT INTO Customer
(Customer_ID, Name, Age)
VALUES (106,"Arjun",34);

-- Get error because age below the 16 check constraint required age equal to 18 of above 18
INSERT INTO Customer
(Customer_ID, Name, Age, Address)
VALUES(107,"LALA",16,"Bihar");

SELECT * FROM Customer;

CREATE TABLE Accounts(
	Account_Id bigint primary key,
    balance decimal(12,2) default 3000,
    open_at date not null,
    Account_Number varchar(50) unique,
    Account_Type varchar(40) not null,
    check(Account_Type IN ('Saving','Current','Salary')),
    Customer_ID bigint, foreign key (Customer_ID) references Customer(Customer_ID)
);

INSERT INTO Accounts (Account_Id,balance,open_at,Account_Number,Account_Type,Customer_ID)
VALUES
	(1001,45000,'2026-3-27',"AN0000001","Saving",101),
    (1002,50000,'2026-5-29',"AN0000002","Current",102),
    (1003,75000,'2026-9-07',"AN0000003","Salary",103),
    (1004,66000,'2026-8-03',"AN0000004","Saving",104),
    (1005,97000,'2026-6-17',"AN0000005","Current",105);
    
-- For checking default constraint work right or wrong when we not enter any value in balance they automatically insert 3000.00
INSERT INTO Accounts (Account_Id,open_at,Account_Number,Account_Type,Customer_ID)
VALUES
	(1006,'2026-8-09',"AN0000006","Saving",106);

-- Get error because Account type is other but check constraint required 'Saving','Current','Salary' one of this
INSERT INTO Accounts (Account_Id,balance,open_at,Account_Number,Account_Type,Customer_ID)
VALUES
	(1007,45550,'2026-8-09',"AN0000007","Other",107);

SELECT * FROM Accounts;

CREATE TABLE Transactions(
	Transaction_ID bigint primary key,
    Transaction_at date default (current_date),
    Transaction_Type varchar(50) not null,
    Transaction_Number varchar(100) unique,
    check(Transaction_Type IN ('Deposit','Transfer','Withdrawal','Payment')),
    Account_ID bigint, foreign key (Account_ID) references Accounts(Account_ID)
);

INSERT INTO Transactions(Transaction_ID,Transaction_at,Transaction_Type,Transaction_Number,Account_ID)
VALUES 
	(10001,'26-9-22',"Deposit","TR0000001",1001),
    (10002,'26-10-21',"Transfer","TR0000002",1002),
    (10003,'26-11-20',"Withdrawal","TR0000003",1003),
    (10004,'26-6-22',"Payment","TR0000004",1004),
    (10005,'26-7-02',"Deposit","TR0000005",1005);
    
 -- For checking default constraint work right or wrong when we not enter any value in Transaction_at they automatically insert Current_Date().   
INSERT INTO Transactions(Transaction_ID,Transaction_Type,Transaction_Number,Account_ID)
VALUES 
	(10006,"Deposit","TR0000006",1006);

-- Get error because Transaction type is 'other' but check constraint required 'Deposite','Transfer','Payment','Withdrawal' one of this
INSERT INTO Transactions(Transaction_ID,Transaction_at,Transaction_Type,Transaction_Number,Account_ID)
VALUES 
	(10007,'26-9-22',"Other","TR0000007",1007);

SELECT * FROM Transactions;

CREATE TABLE Loan(
	Loan_ID bigint primary key,
    Loan_Type varchar(255) default 'Home Loan',
    Loan_Amount decimal(12,2) not null,
    Interest_Rate float not null,
    Loan_Number varchar(20) unique,
    check(Loan_Amount>400000),
    Transaction_ID bigint, foreign key(Transaction_ID) references Transactions(Transaction_ID)
);

INSERT INTO Loan(Loan_ID,Loan_Type,Loan_Amount,Interest_Rate,Loan_Number,Transaction_ID)
VALUE
	(100001,"Home Loan",410000,5.6,"LN0000001",10001),
    (100002,"Car Loan",780000,4.5,"LN0000002",10002),
    (100003,"Personal Loan",650000,8.7,"LN0000003",10003),
    (100004,"Educational Loan",960000,7.3,"LN0000004",10004),
    (100005,"Home Loan",440000,2.9,"LN0000005",10005);

-- To check the default constraint work , we don't give the Loan_Type default automatically fill 'Home Care'
INSERT INTO Loan(Loan_ID,Loan_Amount,Interest_Rate,Loan_Number,Transaction_ID)
VALUE
	(100006,610000,5.6,"LN0000006",10006);
 
 -- Get error because Loan_Amount is '33000' but check constraint required is Loan_Amount is greter than 400000
INSERT INTO Loan(Loan_ID,Loan_Type,Loan_Amount,Interest_Rate,Loan_Number,Transaction_ID)
VALUE
	(100007,"Home Loan",330000,5.6,"LN0000007",10007);
    
-- DELETE FROM Loan
-- WHERE Loan_ID IN (100001, 100002, 100003, 100004, 100005);

SELECT * FROM Loan;

CREATE TABLE FD(
	FD_ID bigint primary key,
    FD_Amount decimal(9,2) default 50000,
    FD_Type varchar(90) not null,
    Start_date date default (current_date()),
    Maturity_Date datetime not null,
    Interest_Rate float not null,
    FD_Number varchar(40) unique,
    check(FD_Type IN ('Regular','Tax-Saving','Senior Citizen','Cumulative')),
    Loan_ID bigint, foreign key (Loan_ID) references Loan(Loan_ID)
);

INSERT INTO FD(FD_ID,FD_Amount,FD_Type,Start_date,Maturity_Date,Interest_Rate,FD_Number,Loan_ID)
VALUES
	(1000001,45000,"Regular",'2026-8-9','2027-9-9',4.5,"FD0000001",100001),
    (1000002,75000,"Tax-Saving",'2026-3-19','2027-4-19',5.5,"FD0000002",100002),
    (1000003,50000,"Senior Citizen",'2026-6-12','2027-7-12',6.5,"FD0000003",100003),
    (1000004,68000,"Regular",'2026-9-29','2027-10-29',7.5,"FD0000004",100004),
    (1000005,33000,"Cumulative",'2026-11-26','2027-12-26',4.5,"FD0000005",100005);

-- To check the default constraint work , we don't give the FD_Amount & Start_date default automatically fill '50000' & 'current_date()'
INSERT INTO FD(FD_ID,FD_Type,Maturity_Date,Interest_Rate,FD_Number,Loan_ID)
VALUES
	(1000006,"Regular",'2027-12-9',4.5,"FD0000006",100006);

-- Get error because FD_type is 'Corporate' but check constraint required 'Regular','Tax-Saving','Senior Citizen','Cumulative' one of this
INSERT INTO FD(FD_ID,FD_Amount,FD_Type,Start_date,Maturity_Date,Interest_Rate,FD_Number,Loan_ID)
VALUES
	(1000001,45000,"Corporate",'2026-8-9','2027-9-9',4.5,"FD0000001",100001);

SELECT * FROM FD;