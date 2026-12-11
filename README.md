# Online-Bookstore-SQL-Project
SQL Data Analysis Project using MySQL – Online Bookstore Database
# Online Bookstore SQL Analysis Project

## Project Overview
The Online Bookstore SQL Project is a database management and business analysis project developed using MySQL.

The project analyzes books, customers, and customer orders to generate meaningful business insights using SQL queries.

## Technologies Used
- MySQL
- SQL
- MySQL Workbench

## Database Tables
1. Books – Book details, genre, author, price and stock.
2. Customers – Customer information and location.
3. Orders – Order details, quantity and total amount.

## SQL Concepts Covered

### Basic SQL
- CREATE DATABASE and CREATE TABLE
- SELECT and WHERE
- ORDER BY and LIMIT
- DISTINCT
- BETWEEN
- SUM and aggregate functions

### Advanced SQL
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- COUNT, SUM and AVG
- COALESCE
- Revenue analysis
- Customer spending analysis
- Book sales by genre and author
- Stock remaining analysis

## Business Questions Answered
1. Which books belong to the Fiction genre?
2. Which books were published after 1950?
3. How many books are available in stock?
4. Which book has the highest price?
5. What is the total revenue generated?
6. Which genre sells the most books?
7. Which customers place at least two orders?
8. Which book is ordered most frequently?
9. Which authors generate the most book sales?
10. Which customers spend the most?


## SQL Analysis & Queries
## 1) Retrive all books in the "Fiction" genre:
```sql
select * from Books
where Genre='Fiction';
```
## 2) Find books published after the year 1950
```sql
select * from Books
where Published_Year>1950;
```
## 3) List all the customers from the canada
```sql
select * from customers
where Country = "canada";
```

## 4) Show orders placed in November 2023
```sql
select * from orders
where order_date between '2023-11-01' and '2023-11-30';
```
## 5) Retrieve the total stock of books available:

```sql
select sum(stock) as Total_stock
from Books;
```

## 6) Find the details of the most expensive book:
```sql
select * from Books
order by Price desc limit 1;
```

## 7) Show all customers who ordered more than 1 qantity of a book:
```sql
select * from orders
where quantity >1;
```

## 8) Retrive all orders where total amount exceeds $20:
```sql
select * from orders
where Total_Amount >20;
```

## 9) List all genres available in the Books table:
```sql
select distinct genre from Books;
```

## 10) Find the book with the lowest stock:
```sql
select * from Books order by stock limit 1;
```

## 11) Calculate the total revenue generated from all orders;
```sql
select sum(Total_Amount) as revenue from orders;
```

### advance quetions
## 1) Retrieve the total number of books sold for each genre;
```sql
select b.Genre, sum(o.Quantity)
as total_Book_sold
from orders o
join Books b on o.Book_ID = b.Book_ID
group by b.genre;
```

## 2) Find the average price of books in the "fantasy" genre:
```sql
select avg(Price) as average_price 
from Books where Genre="fantasy";
```

## 3)List customers who have placed at least 2 orders:
```sql
select * from orders;
select c.customer_name, o.customer_ID, count(o.order_ID)as total_orders
from customers c 
join orders o on c.customer_id=o.customer_id
group by o.customer_ID
having count(o.order_ID)>=2;
```

## 4) Find the most frequently ordered book:
```sql
select o.Book_ID, count(o.order_ID) as order_count, b.Title
from orders o
join Books b on o.book_id=b.book_id
group by o.Book_ID
order by order_count desc limit 1;
```

## 5)Show the top 3 most expensive books of 'fantasy' genre:
```sql
select * from  books 
where genre='fantasy'
 order by Price desc limit 3;
```
 
## 6) Retrieve the total quantity of books sold by each author:
```sql
select b.author, sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_Id
group by b.author;
```
 
## 7)list cities where customers who spent over 30$ are located:
```sql
select  distinct c.city, total_amount
 from orders o
 join customers c on o.customer_id=c.customer_id
 where o.total_amount> 30;
```
 
## 8) find the customer who spent the most on orders:
```sql
select c.customer_name, c.customer_id, sum(o.Total_amount) as total
from customers c
join orders o on c.customer_id=o.customer_id
group by c.customer_id
order by Total desc
limit 5;
```

## 9)calculate the stock remaining after fulfilling all orders:
```sql
select b.title, b.book_id, b.stock, coalesce(sum(o.quantity), 0) as order_quantity,
 b.stock - coalesce(sum(o.quantity), 0) as remaining_quantity
from books b
left join orders o on b.book_id=o.book_id
group by b.book_id;
```

## Key Learning Outcomes
- Database design and table relationships.
- Writing SQL queries for business analysis.
- Extracting insights using JOIN and aggregate functions.
- Analyzing customer behavior and sales performance.
- Understanding inventory and revenue analysis.


## Key Project Insights
1. Book Inventory Analysis
- The Books table contains 500 book records.
- There are 60 books available in the Fiction genre.
- 292 books were published after 1950.
- SQL aggregation was used to calculate the total available stock.
2. Customer Analysis
- The Customers table contains 500 customer records.
- The analysis identified 139 customers who placed at least two orders.
- Customer spending analysis identified the top five customers based on total order value.
- Customer location data can help businesses understand their geographical customer distribution.
3. Sales Analysis
- The Orders table contains 500 order records.
- Orders were analyzed to identify frequently ordered books.
- Book sales were grouped by genre to understand genre-wise demand.
- Author-wise sales analysis helped identify book sales across different authors.
4. Revenue Analysis
- SQL aggregate functions such as SUM() were used to calculate total revenue.
- Individual order values were analyzed to identify orders exceeding $20 and $30.
- Customer-wise spending analysis helped identify high-value customers.
5. Inventory Analysis
- LEFT JOIN() and COALESCE() were used to calculate ordered quantities for each book.
- Remaining stock was calculated by subtracting ordered quantities from available stock.
- This analysis can help businesses monitor inventory and identify books that may require restocking.
6. Genre and Pricing Analysis
- Fantasy books were analyzed using AVG() to calculate average book prices.
- The top three most expensive Fantasy books were identified.
- Distinct genres w

## Conclusion

The Online Bookstore SQL Analysis Project demonstrates how MySQL can be used to manage relational databases and extract meaningful business insights from books, customers, and order data.

In this project, I created a relational database consisting of three tables: Books, Customers, and Orders. I performed basic and advanced SQL operations using SELECT, WHERE, ORDER BY, GROUP BY, HAVING, JOIN, LEFT JOIN, SUM, AVG, COUNT, and COALESCE.

The analysis helped explore book inventory, customer purchasing behavior, genre-wise sales, author-wise performance, revenue generation, and remaining stock.

## Author
Pallavi Patil

**Career Interest:** Data Analyst | SQL | Power BI | Python
