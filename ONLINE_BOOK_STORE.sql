/*ONLINE BOOK STORE*/
CREATE DATABASE OnlineBookStore;

USE OnlineBookStore;

-- create tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
	Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(100),
    Published_Year INT,
    Price NUMERIC (10,2),
    Stock int
);
	
CREATE TABLE Customer (
	Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR (100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

RENAME TABLE Customer TO Cutomers;
RENAME TABLE Cutomers TO Customers;

CREATE TABLE Orders (
	Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- RETRIEVE ALL BOOKS IN THE "FICTION" GENRE?

SELECT * FROM Books
where  Genre = 'Fiction';

-- Find books published after the year 1950

SELECT * FROM Books
WHERE Published_Year >  1950;

-- List all customer from the Canada

SELECT * FROM Customers
WHERE Country = 'Canada';

-- Show Order place in November 2023

SELECT * FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- Retrive the total stock of books available;

SELECT SUM(Stock) As Total_Stock
FROM Books;

-- Find the details of the most expensive book;

SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

-- Show all customers who ordered more than 1 quantity of a book:

SELECT * FROM Orders
WHERE Quantity > 1;

-- Retrieve all orders where the total amount exceeds $20;

SELECT * FROM  Orders
WHERE Total_Amount > 20;

-- LIST ALL THE GENRES AVAIALABLE IN BOOKS TABLE

SELECT DISTINCT Genre FROM Books;

-- Find the book with the lowest stock

SELECT * FROM Books
ORDER BY Stock ASC LIMIT 1;

-- Calculate the total revenue generated from all orders;

SELECT SUM(Total_Amount) AS Revenue
FROM Orders;

-- Advance Questions

-- Retrieve the total number of books sold for each genre;(join)

SELECT b.Genre,SUM( o.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.Genre;

-- Find the average price of books in the fantasy genre;

SELECT AVG (price) AS Average_Price
FROM Books 
Where Genre = 'Fantasy';

-- List Customers who have placed at least 2 orders;

SELECT o.Customer_ID,c.Name,COUNT(Order_ID) AS Order_Count
FROM Orders o
JOIN Customers c ON o.Customer_ID=c.Customer_ID
GROUP BY o.Customer_ID,c.name
HAVING COUNT(Order_id) >=2;

-- Find the most frequantly ordered book:

SELECT o.Book_ID, b.Title,COUNT(o.Order_ID) AS Order_Count
FROM Orders o
JOIN Books b ON o.Book_ID = b.Book_ID
Group BY o.Book_ID, b.Title
ORDER BY Order_Count DESC limit 1;

-- Show the top 3 most expensive books of fantasy genre

SELECT * FROM Books
WHERE Genre='Fantasy'
ORDER BY Price DESC LIMIT 3;

-- RETRIEVE THE TOTAL QUANITY OF BOOK SOLD BY EACH AUTHOR

SELECT b.Author,SUM( o.Quantity) AS Total_Books_Sold
FROM Orders o 
JOIN Books b ON o.Book_ID= b.Book_ID
GROUP BY b.Author;

-- LIST THE CITIES WHERE CUSTOMER WHO SPENT OVER $30 are located

SELECT DISTINCT c.City, Total_Amount
FROM Orders o
JOIN customers c ON o.Customer_ID=c.Customer_ID
WHERE o.Total_Amount > 30;


-- Find the customers who spent the most on oders:

SELECT c.Customer_ID, c.Name,SUM(o.Total_Amount) AS Total_Spent
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_id, c.Name
ORDER BY Total_Spent DESC limit 1;

-- Calculate the stock remaining after fulfilling all orders;

SELECT b.Book_ID , b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_Quantity,
		b.Stock- COALESCE(SUM(o.Quantity),0) AS Remaining_Quantity
FROM Books b
LEFT JOIN Orders o ON b.Book_ID=o.book_ID
GROUP BY b.Book_ID;