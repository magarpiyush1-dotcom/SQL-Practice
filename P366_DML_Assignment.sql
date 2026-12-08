CREATE DATABASE Practice2;

USE Practice2;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    balance DECIMAL(10,2)
);

SELECT * FROM customers;

INSERT INTO customers (id, name, city, balance)
VALUES
(1, 'Rahul', 'Pune', 45000),
(2, 'Amit', 'Mumbai', 25000),
(3, 'Priya', 'Kolkata', 55000),
(4, 'Sneha', 'Pune', 15000),
(5, 'Rohan', 'Mumbai', 65000),
(6, 'Anjali', 'Kolkata', 35000),
(7, 'Arjun', 'Pune', 8000),
(8, 'Pooja', 'Mumbai', 50000),
(9, 'Kavita', 'Kolkata', 20000),
(10, 'Sourav', 'Pune', 40000),
(11, 'Neha', 'Mumbai', 12000),
(12, 'Ayesha', 'Kolkata', 75000);


-- 01 | DML Commands


-- 01. Display all records from the customers table.
SELECT * FROM customers;

-- 02. Update the balance of customer Rahul to 60,000.
UPDATE customers 
SET balance=60000 
WHERE id=1;

-- 03. Change the city of customer Amit to Mumbai.
UPDATE customers 
SET city = 'Mumbai' 
WHERE id=2;

-- 04. Increase the balance of all customers from Kolkata by 5,000.
UPDATE customers
SET balance = balance + 5000
WHERE city = 'Kolkata'
AND id>0;

-- 05. Set the balance of customer ID 3 to 75,000.
UPDATE customers
SET balance = 75000
WHERE id = 3;

-- 06. Delete the customer whose ID is 5.
DELETE FROM customers
WHERE id = 5;

-- 07. Delete all customers whose balance is less than 10,000.
DELETE FROM customers
WHERE balance < 10000
AND id>0;


-- 02 | WHERE Clause


-- 08. Display customers who belong to Pune.
SELECT * FROM customers
WHERE city = 'Pune';

-- 09. Display customers whose balance is greater than 30,000.
SELECT * FROM customers 
WHERE balance > 30000;

-- 10. Display customers whose balance is less than 20,000.
SELECT * FROM customers 
WHERE balance < 20000;

-- 11. Display customers whose city is Kolkata.
SELECT * FROM customers
WHERE city = 'Kolkata';

-- 12. Display customers whose balance is exactly 50,000.
SELECT * FROM customers 
WHERE balance = 50000;


-- 03 | Logical Operators


-- 13. Display customers from Pune whose balance is greater than 30,000.
SELECT city,balance FROM customers
WHERE city = 'Pune'
AND balance > 30000;

-- 14. Display customers from Kolkata OR Mumbai.
SELECT * FROM customers
WHERE city = 'Kolkata'
OR city = 'Mumbai';

-- 15. Display customers whose balance is between 20,000 and 60,000.
SELECT * FROM customers
WHERE balance  
BETWEEN 20000 AND 60000;

-- 16. Display customers who do not belong to Pune.
SELECT * FROM customers
WHERE city != 'Pune';

-- We can solve this in both way

SELECT * FROM customers
WHERE NOT city = 'Pune';

-- 17. Display customers whose balance is greater than 25,000 AND city is Mumbai.
SELECT * FROM customers
WHERE balance > 25000
AND city = 'Mumbai';


-- 04 | SQL Clauses


-- 18. Display all customers in ascending order of their names.
SELECT * FROM customers
ORDER BY name ASC;

-- 19. Display all customers in descending order of their balance.
SELECT * FROM customers
ORDER BY balance DESC;

-- 20. Display the top 3 customers with the highest balance.
SELECT * FROM customers
ORDER BY balance DESC
LIMIT 3;

-- 21. Display unique city names using DISTINCT.
SELECT DISTINCT city FROM customers;

-- 22. Display customers whose names start with 'A' using LIKE.
SELECT * FROM customers
WHERE name LIKE 'A%';

-- 23. Display customers whose names end with 'a' using LIKE.
SELECT * FROM customers
WHERE name LIKE '%a';

-- 24. Display customers whose names contain 'ul' using LIKE.
SELECT * FROM customers
WHERE name LIKE '%ul%';

SELECT * FROM customers
WHERE name LIKE '%j%';


-- 05 | Aggregate Functions & GROUP BY


-- 25. Find the total number of customers.
SELECT COUNT(*) FROM customers; 

-- 26. Find the total balance of all customers.
SELECT SUM(balance) FROM customers;

-- 27. Find the average customer balance.
SELECT AVG(balance) FROM customers;

-- 28. Find the maximum customer balance.
SELECT MAX(balance) FROM customers;

-- 29. Find the minimum customer balance.
SELECT MIN(balance) FROM customers;

-- 30. Display the total number of customers in each city.
SELECT city , COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- 31. Display the average balance of customers in each city.
SELECT city , AVG(balance) AS avg_balaance_customers
FROM customers
GROUP BY city;

-- 32. Display the total balance of customers in each city.
SELECT city , SUM(balance) AS total_balance
FROM customers
GROUP BY city;


-- 06 | HAVING Clause


-- 33. Display cities having more than 2 customers.
SELECT city , COUNT(*) AS NO_OF_City_Count
FROM customers
GROUP BY city
HAVING COUNT(*) >= 2;

-- 34. Display cities where the average balance is greater than 30,000.
SELECT city , AVG(balance) AS AVG_OF_City_Balance
FROM customers
GROUP BY city
HAVING AVG(balance) > 30000;

-- 35. Display cities where the total balance is greater than 1,00,000.
SELECT city , SUM(balance) AS TOTAL_OF_City_Balance
FROM customers
GROUP BY city
HAVING SUM(balance) > 100000;