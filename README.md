<div align="center">

# 💎 DATABASE MANAGEMENT SYSTEM
### SQL Practical Project & Examination Preparation

<img src="https://img.shields.io/badge/Database-MySQL-00758F?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/SQL-Practical-4479A1?style=for-the-badge&logo=databricks&logoColor=white" />
<img src="https://img.shields.io/badge/Questions-12-6C63FF?style=for-the-badge" />

**A complete SQL project covering database creation, data manipulation, joins, subqueries, functions and advanced SQL concepts.**

</div>

---

## 🌟 1. Project Overview

The **Database Management System** project demonstrates how SQL is used to create, organize, manage and retrieve information from relational database tables.

This practical project uses a product and customer-based database. It includes product details, categories, customer information, orders, payments and shipping records.

### 🎯 Project Objectives

- Create and manage relational database tables.
- Insert, update and delete records.
- Retrieve and filter information using SQL queries.
- Sort and group records.
- Understand primary keys and foreign keys.
- Combine data using different JOIN operations.
- Perform calculations using aggregate functions.
- Use subqueries and nested queries.
- Work with date and string functions.
- Apply window functions and CASE statements.

---

## 🗂️ 2. Database Structure

The project contains the following six main tables:

| No. | Table Name | Description |
|:---:|---|---|
| 🟦 01 | `products` | Stores product details, prices and stock |
| 🟪 02 | `categories` | Stores product category information |
| 🟩 03 | `customers` | Stores customer details |
| 🟧 04 | `orders` | Stores order item information |
| 🟥 05 | `payments` | Stores payment details and status |
| 🟨 06 | `sippings` | Stores shipping and delivery details |

### 🔗 Table Relationship Overview

```text
             categories
                  |
                  |
               products
                  |
                  |
                orders
               /      \
              /        \
         payments    sippings

             customers
```

> **Note:** This is a conceptual overview. The original CREATE TABLE script does not define all foreign-key relationships shown by the later practice queries.

---

## 🛠️ 3. Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Relational database management |
| SQL | Query language |
| MySQL Command Line | Executing SQL statements |
| Visual Studio Code | Writing and managing SQL files |

---

## 🧱 4. Database Tables and Columns

### 🟦 Products Table

Stores information about available products.

| Column | Data Type | Description |
|---|---|---|
| `product_id` | INT | Primary key |
| `product_name` | VARCHAR(100) | Product name |
| `category` | VARCHAR(50) | Product category |
| `price` | DECIMAL(10,2) | Product price |
| `stock_quantity` | INT | Available stock |
| `added_date` | DATE | Date product was added |

### 🟪 Categories Table

| Column | Data Type | Description |
|---|---|---|
| `category_id` | INT | Primary key |
| `category_name` | VARCHAR(50) | Category name |

### 🟩 Customers Table

| Column | Data Type | Description |
|---|---|---|
| `customer_id` | INT | Primary key |
| `name` | VARCHAR(100) | Customer name |
| `email` | VARCHAR(100) | Unique email |
| `phone_number` | VARCHAR(15) | Contact number |
| `address` | VARCHAR(255) | Customer address |
| `registration_date` | DATE | Registration date |

### 🟧 Orders Table

| Column | Data Type | Description |
|---|---|---|
| `order_item_id` | INT | Primary key |
| `order_id` | INT | Order number |
| `product_id` | INT | Product reference |
| `quantity` | INT | Ordered quantity |
| `subtotal` | DECIMAL(10,2) | Item subtotal |

### 🟥 Payments Table

| Column | Data Type | Description |
|---|---|---|
| `payment_id` | INT | Primary key |
| `order_id` | INT | Order number |
| `payment_date` | DATE | Payment date |
| `amount` | DECIMAL(10,2) | Payment amount |
| `payment_method` | VARCHAR(50) | Payment method |
| `payment_status` | VARCHAR(30) | Payment status |

### 🟨 Sippings Table

| Column | Data Type | Description |
|---|---|---|
| `shipping_id` | INT | Primary key |
| `order_id` | INT | Order number |
| `shipping_date` | DATE | Shipping date |
| `delivery_date` | DATE | Delivery date |
| `shipping_status` | VARCHAR(30) | Shipping status |

---

# 📚 5. SQL Practical Questions (1–12)

## 🟦 QUESTION 01 — INSERT, UPDATE & DELETE

### 1. INSERT

Adds new records to a table.

```sql
insert into products values
(6, 'Wireless Mouse', 'Electronics', 29.99, 150, '2023-06-01');

insert into customers values
(3, 'veena', 'veena.johnson@example.com', '555-1234',
 '789 Pine St, City, State 12345', '2023-06-01');

insert into orders values
(5, 4, 6, 3, 89.97);
```

### 2. UPDATE

Modifies existing records.

```sql
update products
set stock_quantity = stock_quantity - 3
where product_id = 6;
```

### 3. DELETE

Deletes records that match a condition.

```sql
delete from sippings
where day(shipping_date) < 30;
```

**💡 Remember:** INSERT adds data, UPDATE changes data, and DELETE removes selected rows.

---

## 🟪 QUESTION 02 — WHERE, ORDER BY, GROUP BY & HAVING

### 1. WHERE

Filters records using a condition.

```sql
select *
from orders
where order_date >= curdate() - interval 6 month;
```

### 2. ORDER BY

Sorts products from highest to lowest price.

```sql
select product_name, price
from products
order by price desc
limit 5;
```

### 3. GROUP BY and HAVING

Groups orders by customer and displays customers with more than three orders.

```sql
select customer_id, count(order_id) as total_orders
from orders
group by customer_id
having count(order_id) > 3;
```

**💡 Remember:**

| Keyword | Use |
|---|---|
| `WHERE` | Filters individual rows |
| `ORDER BY` | Sorts records |
| `GROUP BY` | Groups similar records |
| `HAVING` | Filters grouped results |
| `LIMIT` | Restricts the number of rows |

---

## 🟩 QUESTION 03 — AND, OR & DISTINCT

### 1. AND

Both conditions must be true.

```sql
select *
from orders
where status = 'Pending'
and payment_status = 'Paid';
```

### 2. OR

At least one condition must be true.

```sql
select *
from products
where stock_quantity < 0;
```

### 3. DISTINCT with JOIN

Returns unique customer records matching the conditions.

```sql
select distinct c.*
from customers c
left join orders o
on c.customer_id = o.customer_id
left join order_items oi
on o.order_id = oi.order_id
where c.registration_date >= '2023-01-01'
or oi.quantity * oi.price > 10000;
```

**💡 Remember:** DISTINCT removes duplicate rows from the result.

---

## 🟨 QUESTION 04 — SORTING & AGGREGATE FUNCTIONS

### 1. Sort Products by Price

```sql
select *
from products
order by price desc;
```

### 2. COUNT()

Counts orders for each customer.

```sql
select customer_id,
count(order_id) as total_orders
from orders
group by customer_id;
```

### 3. SUM()

Calculates the quantity sold for each product and displays the top five.

```sql
select p.product_name,
sum(oi.quantity) as total_quantity_sold
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by total_quantity_sold desc
limit 5;
```

### 📌 Important Aggregate Functions

| Function | Meaning |
|---|---|
| `COUNT()` | Counts records |
| `SUM()` | Calculates total |
| `AVG()` | Calculates average |
| `MIN()` | Finds minimum value |
| `MAX()` | Finds maximum value |

---

## 🟧 QUESTION 05 — COUNT() & AVG()

### 1. Total Customers

```sql
select count(*) as total_customers
from customers;
```

### 2. Average Order Value

```sql
select avg(order_total) as average_order_value
from (
    select order_id,
    sum(quantity * price) as order_total
    from order_items
    group by order_id
) as order_totals;
```

**💡 Remember:** COUNT() counts records, while AVG() calculates the average value.

---

## 🟥 QUESTION 06 — ALTER TABLE & FOREIGN KEY

### 1. Add Customer Foreign Key

```sql
alter table orders
add constraint fk_customer
foreign key (customer_id)
references customers(customer_id);
```

### 2. Add Product Foreign Key

```sql
alter table order_items
add constraint fk_product
foreign key (product_id)
references products(product_id);
```

### 🔐 Important Constraints

| Constraint | Purpose |
|---|---|
| `PRIMARY KEY` | Uniquely identifies a row |
| `FOREIGN KEY` | Connects related tables |
| `UNIQUE` | Prevents duplicate values |
| `NOT NULL` | Does not allow NULL values |
| `DEFAULT` | Sets a default value |
| `CHECK` | Validates a condition |

---

## 🟦 QUESTION 07 — SQL JOINS

JOIN combines related records from multiple tables.

### 1. INNER JOIN

Returns matching records from both tables.

```sql
select p.product_name, c.category_name
from products p
inner join categories c
on p.category = c.category_name;
```

### 2. LEFT JOIN

Returns all records from the left table and matching records from the right table.

```sql
select c.customer_id, c.name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;
```

### 3. RIGHT JOIN

Returns all records from the right table and matching records from the left table.

```sql
select s.shipping_id,
s.shipping_date,
s.delivery_date,
o.order_id
from sippings s
right join orders o
on s.order_id = o.order_id
where s.shipping_status = 'Delivered';
```

### 4. UNION

Combines two SELECT results and removes duplicates.

```sql
select c.customer_id, c.name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null

union

select c.customer_id, c.name
from customers c
right join orders o
on c.customer_id = o.customer_id
where c.customer_id is null;
```

### 📊 JOIN Comparison

| JOIN Type | Result |
|---|---|
| INNER JOIN | Matching rows from both tables |
| LEFT JOIN | All left rows and matching right rows |
| RIGHT JOIN | All right rows and matching left rows |
| FULL OUTER JOIN | All rows from both tables |
| SELF JOIN | A table joined with itself |
| CROSS JOIN | Every combination of rows |

> MySQL does not directly support `FULL OUTER JOIN`. It can be emulated using LEFT JOIN and RIGHT JOIN with UNION.

---

## 🟪 QUESTION 08 — SUBQUERIES

A subquery is a query written inside another SQL query.

### 1. IN Operator

Finds orders belonging to customers registered after the given date.

```sql
select *
from orders
where customer_id in (
    select customer_id
    from customers
    where registration_date > '2022-12-31'
);
```

### 2. MAX() with Subquery

Finds the customer or customers with the highest total spending.

```sql
select customer_id,
sum(total_amount) as total_spent
from orders
group by customer_id
having sum(total_amount) = (
    select max(total_spent)
    from (
        select sum(total_amount) as total_spent
        from orders
        group by customer_id
    ) as temp
);
```

### 3. NOT IN

Finds products that do not appear in the order_items table.

```sql
select *
from products
where product_id not in (
    select product_id
    from order_items
);
```

**💡 Remember:**

- `IN` checks whether a value matches a list of values.
- `NOT IN` checks whether a value is absent from a list.
- A subquery is executed as part of another query.

---

## 🟩 QUESTION 09 — DATE FUNCTIONS

### 1. MONTH()

Extracts the month from a date and counts orders.

```sql
select month(order_date) as order_month,
count(order_id) as total_orders
from orders
group by month(order_date);
```

### 2. DATEDIFF()

Calculates the difference between shipping and delivery dates.

```sql
select order_id,
shipping_date,
delivery_date,
datediff(delivery_date, shipping_date) as delivery_days
from sippings;
```

### 3. DATE_FORMAT()

Displays a date in day-month-year format.

```sql
select order_id,
date_format(order_date, '%d-%m-%Y') as formatted_date
from orders;
```

### 📅 Important Date Functions

| Function | Purpose |
|---|---|
| `CURDATE()` | Current date |
| `NOW()` | Current date and time |
| `YEAR()` | Extracts year |
| `MONTH()` | Extracts month |
| `DAY()` | Extracts day |
| `DATEDIFF()` | Difference between dates |
| `DATE_FORMAT()` | Formats a date |

---

## 🟧 QUESTION 10 — STRING FUNCTIONS

String functions manipulate text values.

### 1. TRIM()

Removes spaces from the beginning and end of a string.

```sql
select trim(name) as name
from customers;
```

### 2. TRIM() with Customer Name

```sql
select trim(name) as customer_name
from customers;
```

### 3. COALESCE() and NULLIF()

Displays `Not Provided` when email is NULL or an empty string.

```sql
select customer_id,
name,
coalesce(nullif(trim(email), ''), 'Not Provided') as email
from customers;
```

### 🔤 Important String Functions

| Function | Purpose |
|---|---|
| `TRIM()` | Removes extra spaces at both ends |
| `UPPER()` | Converts text to uppercase |
| `LOWER()` | Converts text to lowercase |
| `LENGTH()` | Returns string length in bytes |
| `CONCAT()` | Combines strings |
| `SUBSTRING()` | Extracts part of a string |
| `REPLACE()` | Replaces text |
| `COALESCE()` | Returns the first non-NULL value |
| `NULLIF()` | Returns NULL when two values are equal |

---

## 🟥 QUESTION 11 — WINDOW FUNCTIONS

Window functions perform calculations across related rows without combining them into a single result row.

### 1. RANK()

Ranks customers according to their total spending.

```sql
select customer_id,
total_spent,
rank() over (order by total_spent desc) as customer_rank
from (
    select customer_id,
    sum(total_amount) as total_spent
    from orders
    group by customer_id
) as temp;
```

### 2. CUMULATIVE REVENUE

Calculates running monthly revenue.

```sql
select order_month,
monthly_revenue,
sum(monthly_revenue) over (order by order_month) as cumulative_revenue
from (
    select date_format(order_date, '%Y-%m') as order_month,
    sum(total_amount) as monthly_revenue
    from orders
    group by date_format(order_date, '%Y-%m')
) as temp;
```

### 3. RUNNING TOTAL

Counts orders cumulatively in date order.

```sql
select order_id,
order_date,
count(order_id) over (
    order by order_date, order_id
    rows between unbounded preceding and current row
) as running_total
from orders;
```

### 📈 Important Window Functions

| Function | Purpose |
|---|---|
| `ROW_NUMBER()` | Assigns a unique row number |
| `RANK()` | Assigns a rank with gaps after ties |
| `DENSE_RANK()` | Assigns ranks without gaps |
| `SUM() OVER()` | Calculates a window sum |
| `COUNT() OVER()` | Calculates a window count |
| `AVG() OVER()` | Calculates a window average |

---

## 🟨 QUESTION 12 — CASE STATEMENT

CASE applies conditional logic in SQL, similar to IF-ELSE statements in programming.

### 1. Customer Loyalty Status

Assigns Gold, Silver or Bronze status according to total spending.

```sql
select customer_id,
sum(total_amount) as total_spent,
case
    when sum(total_amount) > 50000 then 'Gold'
    when sum(total_amount) between 20000 and 50000 then 'Silver'
    else 'Bronze'
end as loyalty_status
from orders
group by customer_id;
```

### 2. Product Sales Category

Classifies products according to the total quantity sold.

```sql
select p.product_id,
p.product_name,
sum(oi.quantity) as total_sold,
case
    when sum(oi.quantity) > 500 then 'Best Seller'
    when sum(oi.quantity) between 200 and 500 then 'Popular'
    else 'Regular'
end as product_category
from products p
inner join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name;
```

**💡 Remember:** CASE checks conditions in order and returns the result for the first matching condition.

---

# 🎓 6. Important SQL Viva Questions

| No. | Question | Short Answer |
|:---:|---|---|
| 1 | What is SQL? | Structured Query Language |
| 2 | What is a database? | An organized collection of data |
| 3 | What is a Primary Key? | A unique identifier for each row |
| 4 | What is a Foreign Key? | A key that references another table |
| 5 | What is JOIN? | Combines related records from tables |
| 6 | What is a Subquery? | A query inside another query |
| 7 | What is DISTINCT? | Removes duplicate result rows |
| 8 | What is GROUP BY? | Groups rows with the same values |
| 9 | What is ORDER BY? | Sorts the result |
| 10 | What is NULL? | Represents a missing or unknown value |
| 11 | What is UNION? | Combines SELECT results and removes duplicates |
| 12 | What is CASE? | Applies conditional logic |
| 13 | What is COUNT()? | Counts rows or non-NULL values |
| 14 | What is AVG()? | Calculates an average |
| 15 | What is a Window Function? | Calculates across related rows while retaining rows |

### ⚡ Important Differences

| Concept 1 | Concept 2 | Difference |
|---|---|---|
| WHERE | HAVING | WHERE filters rows; HAVING filters groups |
| DELETE | DROP | DELETE removes rows; DROP removes a database object |
| DELETE | TRUNCATE | DELETE can filter rows; TRUNCATE removes all rows |
| UNION | UNION ALL | UNION removes duplicates; UNION ALL retains them |
| PRIMARY KEY | UNIQUE | Both enforce uniqueness; a primary key also identifies each row and cannot be NULL |
| RANK() | DENSE_RANK() | RANK can leave gaps; DENSE_RANK does not |

---

# 🧪 7. Important Corrections Before Running the Full Project

The original practical script creates six tables, but some later questions refer to additional columns and a table that are not present in those CREATE TABLE statements.

Check these points before executing all queries:

| Issue | Required Correction |
|---|---|
| `order_items` table | Create it, or consistently use the existing `orders` structure |
| `orders.customer_id` | Add the column before using customer-based order queries |
| `orders.order_date` | Add the column before date-based order queries |
| `orders.status` | Add the column before filtering by status |
| `orders.payment_status` | Add the column or use the `payments` table |
| `orders.total_amount` | Add or calculate this value consistently |
| `order_items.price` | Add the column if queries use `quantity * price` |
| `customers.customer_name` | Use the existing column `name` |
| Shipping date query | Read `shipping_date` and `delivery_date` from `sippings` |
| Question 7 UNION | Use `c.name` and `c.customer_id IS NULL` for unmatched right-side rows |

**Important:** Do not run the later queries as one batch until the schema is corrected. The README documents the supplied practical questions and their intended concepts; it does not claim that every query runs against the initial schema unchanged.

---

# 🏆 8. Exam Preparation — 50 Marks

Use this checklist to revise the full syllabus.

| Topic | Preparation Priority |
|---|---|
| CREATE, INSERT, SELECT | ⭐⭐⭐ |
| UPDATE and DELETE | ⭐⭐⭐ |
| WHERE, AND, OR | ⭐⭐⭐ |
| ORDER BY, GROUP BY, HAVING | ⭐⭐⭐ |
| COUNT, SUM, AVG, MIN, MAX | ⭐⭐⭐ |
| INNER, LEFT, RIGHT JOIN | ⭐⭐⭐ |
| Subqueries and IN / NOT IN | ⭐⭐⭐ |
| Date and String Functions | ⭐⭐ |
| Window Functions | ⭐⭐⭐ |
| CASE Statements | ⭐⭐⭐ |
| Primary Key and Foreign Key | ⭐⭐⭐ |

### ✅ Final Revision Checklist

- [ ] Practise all CREATE TABLE statements.
- [ ] Practise INSERT, UPDATE and DELETE.
- [ ] Understand WHERE and HAVING.
- [ ] Practise all JOIN types.
- [ ] Solve subquery examples.
- [ ] Revise aggregate functions.
- [ ] Practise date and string functions.
- [ ] Understand RANK and DENSE_RANK.
- [ ] Practise CASE WHEN statements.
- [ ] Revise the viva questions.

---

## 💙 9. Conclusion

This project provides practical knowledge of SQL and relational database management. It covers basic SQL commands as well as advanced concepts such as JOINs, subqueries, aggregate functions, date functions, string functions, window functions and CASE statements.

By practising all 12 question sections and understanding each query, students can improve their database skills and prepare confidently for SQL practical and viva examinations.

<div align="center">

### 🌟 PRACTICE • LEARN • IMPROVE 🌟

**Thank You!**

*SQL Database Management System — Practical Project*

</div>
