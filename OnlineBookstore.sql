-- create database 
create database OnlineBookstore;

use OnlineBookstore;

-- Create table
create table Books(
Book_Id serial primary key,
Title varchar (100),
Author varchar(100),
Genre varchar(50),
Published_Year int,
Price numeric(10,2),
Stock int 
);

create table Customers(
Customer_ID serial primary key,
Customer_Name varchar(100),
Email varchar(100),
Phone varchar(15),
City varchar(50),
Country varchar(150)
);


create table Orders (
Order_ID serial primary key,
Customer_ID int references customers(Customer_ID),
Book_ID int references Books(Book_ID),
Order_Date date,
Quantity int ,
Total_Amount numeric(10,2)
);

select * from orders;
select * from customers;
select * from Books;

-- 1) Retrive all books in the "Fiction" genre:
select * from Books
where Genre='Fiction';

-- 2) Find books published after the year 1950
select * from Books
where Published_Year>1950;

-- 3) List all the customers from the canada:
select * from customers
where Country = "canada";

-- 4) Show orders placed in November 2023:
select * from orders
where order_date between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(stock) as Total_stock
from Books;
-- total stock = 25056

-- 6) Find the details of the most expensive book:
select * from Books
order by Price desc limit 1;

-- 7) Show all customers who ordered more than 1 qantity of a book:
select * from orders
where quantity >1;

-- 8) Retrive all orders where total amount exceeds $20:
select * from orders
where Total_Amount >20;

-- 9) List all genres available in the Books table:
select distinct genre from Books;

-- 10) Find the book with the lowest stock:
select * from Books order by stock limit 1;

-- 11) Calculate the total revenue generated from all orders;
select sum(Total_Amount) as revenue from orders;

-- advance quetions
-- 1) Retrieve the total number of books sold for each genre;
select b.Genre, sum(o.Quantity)
as total_Book_sold
from orders o
join Books b on o.Book_ID = b.Book_ID
group by b.genre;

-- 2) Find the average price of books in the "fantasy" genre:
select avg(Price) as average_price 
from Books where Genre="fantasy";

-- 3)List customers who have placed at least 2 orders:
select * from orders;
select c.customer_name, o.customer_ID, count(o.order_ID)as total_orders
from customers c 
join orders o on c.customer_id=o.customer_id
group by o.customer_ID
having count(o.order_ID)>=2;

-- 4) Find the most frequently ordered book:
select o.Book_ID, count(o.order_ID) as order_count, b.Title
from orders o
join Books b on o.book_id=b.book_id
group by o.Book_ID
order by order_count desc limit 1;

-- 5)Show the top 3 most expensive books of 'fantasy' genre:
select * from  books 
where genre='fantasy'
 order by Price desc limit 3;
 
--  6) Retrieve the total quantity of books sold by each author:
select b.author, sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_Id
group by b.author;
 
--  7)list cities where customers who spent over 30$ are located:
select  distinct c.city, total_amount
 from orders o
 join customers c on o.customer_id=c.customer_id
 where o.total_amount> 30;
 
--  8) find the customer who spent the most on orders:
select c.customer_name, c.customer_id, sum(o.Total_amount) as total
from customers c
join orders o on c.customer_id=o.customer_id
group by c.customer_id
order by Total desc
limit 5;

-- 9)calculate the stock remaining after fulfilling all orders:
select b.title, b.book_id, b.stock, coalesce(sum(o.quantity), 0) as order_quantity,
 b.stock - coalesce(sum(o.quantity), 0) as remaining_quantity
from books b
left join orders o on b.book_id=o.book_id
group by b.book_id;