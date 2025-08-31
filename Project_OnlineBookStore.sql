-- Create Database
-- create database Online_Bookstore;        

-- Switch to the database
-- \c:OnlineBookstore

-- Create Tables Books
--drop table if exists Books;
create table Books (
	Book_ID serial primary key,
	Title varchar(100),
	Author varchar(100),
	Genre varchar(50),
	Published_Year int,
	Price numeric(10,2),
	Stock int
);

--Create table Customers
--drop table Customers;
create table Customers(
	Customer_ID serial primary key,
	Name varchar(100),
	Email varchar(100),
	Phone varchar(15),
	City varchar(50),
	Country varchar(150)
);


-- Create tables Orders
--drop table Orders;
create table Orders(
	Order_ID serial primary key,
	Customer_ID int references Customers(Customer_ID),
	Book_ID int references Books(Book_ID),
	Order_Date date,
	Quantity int,
	Total_Amount numeric(10,2)
	
);

-- Show Tables
select * from Books;
select * from Customers;
select * from Orders;

-- Import Data into Books Table
copy Books (Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
from 'C:\Documents\DataAnalyst(Udemy)\02_SQL(Udemy)\Project_Online_Book_Store\Data\Books.csv'
csv header;

-- Import Data into Customers Table
copy Customers (Customer_ID,Name,Email,Phone,City,Country)
from 'C:\Documents\DataAnalyst(Udemy)\02_SQL(Udemy)\Project_Online_Book_Store\Data\Customers.csv'
csv header;

-- Import Data into Orders Table
copy Orders (Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
from 'C:\Documents\DataAnalyst(Udemy)\02_SQL(Udemy)\Project_Online_Book_Store\Data\Orders.csv'
csv header;


-- Show Tables
select * from Books;
select * from Customers;
select * from Orders;

/* Basic Queries */
 -- 1) Retrieve all books in the "Fiction" genre
select * from Books;

select * from Books
where Genre='Fiction';

 
 -- 2) Find books published after the year 1950
select * from Books;

select * from Books
where Published_Year > 1950;

 
 -- 3) List all customers from the Canada
select * from Customers;

select * from Customers
where Country='Canada';
 
 -- 4) Show orders placed in November 2023
select * from Orders;

select * from Orders
where Order_Date between '2023-11-01' and '2023-11-30';
 
 -- 5) Retrieve the total stock of books available
 select * from Books;

select sum(Stock) as Total_Stock
from Books;
 
 -- 6) Find the details of the most expensive book
select * from Books;

select * from Books
order by Price desc
limit 1;
 

 
 -- 7) Show all customers who ordered more than 1 quantity of a book
 select * from Orders;

 select * from Orders
 where Quantity > 1;

 
 -- 8) Retrieve all orders where the total amount exceeds $20
 select * from Orders;

 select * from Orders
 where Total_Amount > 20;
 
 -- 9) List all genres available in the Books table
select * from Books;

select distinct(Genre) as Unique_Genre
from Books;

 
 -- 10) Find the book with the lowest stock
select * from Books;

select *
from Books order by Stock
limit 1;
 
 -- 11) Calculate the total revenue generated from all order
select * from Orders;

select sum(Total_Amount) as Total_Revenue
from Orders;

-- Show Tables
select * from Books;
select * from Customers;
select * from Orders;

 /* Advance Queries */
--  1) Retrieve the total number of books sold for each genre
select * from Books;
select * from Orders;

select b.Genre ,sum(o.Quantity) as Total_Book_Sold
from Books as b
join Orders as o
on b.Book_ID = o.Book_ID
group by b.Genre;


--  2) Find the average price of books in the "Fantasy" genre
select * from Books;

select round(avg(Price),2) as Avg_Price
from Books
where Genre='Fantasy';


--  3) List customers who have placed at least 2 orders
select * from Orders;

select Customer_ID, count(Order_ID) as Order_Count
from Orders
group by Customer_ID
having count(Order_ID)>=2;


select o.Customer_ID,c.Name ,count(o.Order_ID) as Order_Count
from Orders o
join Customers c
on o.Customer_ID = c.Customer_ID
group by o.Customer_ID, c.Name
having count(Order_ID)>=2;

--  4) Find the most frequently ordered book
select*from Orders;

select book_id,count(order_id) as Order_Count
from orders
group by book_id
order by Order_Count desc
limit 1;

select o.book_id,b.title,count(o.order_id) as Order_Count
from orders o
join books b on o.book_id = b.book_id
group by o.book_id,b.title
order by Order_Count desc
limit 1;


--  5) Show the top 3 most expensive books of 'Fantasy' Genre 
select * from Books;

select * from Books
where Genre='Fantasy'
order by Price desc
limit 3;


-- 6) Retrieve the total quantity of books sold by each author
select * from Books;
select * from Orders;

select b.Author,sum(o.Quantity) as Total_Book_Sold
from Orders o
join Books b on o.Book_ID = b.Book_ID
group by b.Author;

--  7) List the cities where customers who spent over $30 are located
select * from Orders;

select distinct(c.City),o.Total_Amount
from Orders o
join Customers c on o.Customer_ID = c.Customer_ID
where o.Total_Amount>30;


--  8) Find the customer who spent the most on orders
select * from Orders;

select c.Customer_ID,c.Name,sum(o.Total_Amount) as Total_Spent
from Orders o
join Customers c on o.Customer_ID = c.Customer_ID
group by c.Customer_ID,c.Name
order by Total_Spent desc
limit 1;

--  9) Calculate the stock remaining after fulfilling all orders
select*from Orders;

select b.Book_ID,b.Title,b.Stock,coalesce(sum(o.Quantity),0) as Order_Quantity,
	   b.Stock-coalesce(sum(o.Quantity),0) as Remaining_Quantity
from Books b
left join Orders o on b.Book_ID = o.Book_ID
group by b.Book_ID
order by b.Book_ID;



