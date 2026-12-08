CREATE DATABASE BankDB;

USE BankDB;

CREATE TABLE Customer(
customer_id INT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(100) UNIQUE,
city VARCHAR(100),
balance decimal(12,2) default 20000,
dob DATE);

INSERT INTO Customer(customer_id,full_name,email,phone,city,balance,dob)
VALUES
	(101,"Piyush Magar","piyush@gmail.com","9028959823","Nashik",40000,'2005-8-29'),
    (102,"Deep shalke","deep@gmail.com","9028959845","Pune",55000,'2004-10-19'),
    (103,"Rahul Kumar","rahul@gmail.com","9028959820","Mumbai",59000,'2010-8-30'),
    (104,"Harsh Jadhav","harsh@mail.com","9028959833","Nagpur",90000,'2005-10-20'),
    (105,"Karan Kushare","karan@gmail.com","9028959863","Delhi",44000,'2003-6-30');

SELECT * FROM Customer;

SELECT * FROM Customer WHERE city='Pune';

UPDATE Customer set balance=60000 WHERE Customer_id=103;

UPDATE Customer set balance=45000 WHERE city='Delhi';