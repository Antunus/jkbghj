CREATE TABLE IF NOT EXISTS Salesman (
    Saleman_id TEXT PRIMARY KEY,
    Name TEXT,
    City TEXT,
    Commission TEXT
);

INSERT INTO Salesman (Saleman_id, Name, City, Commission) VALUES
("S001", "John Doe", "New York", "0.15"),
("S002", "Jane Smith", "Los Angeles", "0.13"),
("S005", "Emily Davis", "Chicago", "0.11"),
("S006", "Michael Brown", "Houston", "0.14"),
("S007", "Sarah Wilson", "Phoenix", "0.13"),
("S003", "David Johnson", "Chicago", "0.12");

CREATE TABLE IF NOT EXISTS Customer (
    Customer_id TEXT,
    Cust_Name TEXT PRIMARY KEY,
    City TEXT,
    Grade TEXT,
    Salesman_id TEXT
);

INSERT INTO Customer (Customer_id, Cust_Name, City, Grade, Salesman_id) VALUES
("3002", "Alice Johnson", "New York", "100", "S001"),
("3007", "Bob Smith", "Los Angeles", "200", "S001"),
("3005", "Charlie Brown", "Chicago", "200", "S002"),
("3008", "Diana Prince", "Houston", "300", "S002"),
("3004", "Ethan Hunt", "Phoenix", "300", "S006"),
("3009", "Fiona Gallagher", "Chicago", "100", "S003"),
("3003", "George Martin", "New York", "200", "S007"),
("3001", "Hannah Baker", "Los Angeles", "", "S005");

CREATE TABLE IF NOT EXISTS Orders (
    Ord_no TEXT PRIMARY KEY,
    Purch_amt TEXT,
    Ord_date TEXT,
    Customer_id TEXT,
    Salesman_id TEXT
);
INSERT INTO Orders (Ord_no, Purch_amt, Ord_date, Customer_id, Salesman_id) VALUES
("70001", "1500", "2024-01-15", "3002", "S001"),
("70009", "2500", "2024-02-20", "3007", "S001"),
("70002", "2000", "2024-03-10", "3005", "S002"),
("70004", "3000", "2024-04-05", "3008", "S002"),
("70007", "3500", "2024-05-12", "3004", "S006"),
("70005", "1800", "2024-06-18", "3009", "S003");

-- Queries--

--Matching the customers and salesman based on the city they are located in.
SELECT Cust_Name, Salesman.Name,Salesman.City
FROM Customer
JOIN Salesman ON Customer.City = Salesman.City

--link the customers to their respective salesmen
SELECT Cust_Name, Salesman.Name
FROM Customer
JOIN Salesman ON Customer.Salesman_id = Salesman.Saleman_id

--Fecthing orders where customer`s cities does not match with the salesman`s city
SELECT Ord_no, Purch_amt, Ord_date, Customer_id, Salesman_id
FROM Orders
JOIN Customer ON Orders.Customer_id = Customer.Customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Saleman_id
WHERE Customer.City <> Salesman.City

--Fecthing all orders with customer`s name
SELECT Ord_no, Purch_amt, Ord_date, Customer_id, Salesman_id, Cust_Name
FROM Orders
JOIN Customer ON Orders.Customer_id = Customer.Customer_id

--Customers with grades
SELECT Customer.Cust_Name AS "Customer", Customer.Grade AS "Grade"
FROM Orders
JOIN Customer ON Orders.Customer_id = Customer.Customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Saleman_id
WHERE Customer.Grade IS NOT NULL

--Customers with salesman where commission is between 0.12 and 0.15
SELECT Customer.Cust_Name AS "Customer", Salesman.Name AS "Salesman", Salesman.Commission AS "Commission", Salesman.City AS "City"
FROM customer
JOIN Salesman ON customer.Salesman_id = Salesman.Saleman_id
WHERE Salesman.Commission BETWEEN 0.12 AND 0.15

--Calculating commission for order where customer grade is 200 or greater
SELECT Orders.Ord_no AS "Order Number", Customer.Cust_Name AS "Customer", Salesman.Commission AS "Commission", Orders.Purch_amt AS "Purchase Amount"
FROM Orders
JOIN Customer ON Orders.Customer_id = Customer.Customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Saleman_id
WHERE Customer.Grade >= 200; 




