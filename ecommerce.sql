drop database if exists exam_db;

create database exam_db;

use exam_db;


-- 1. products table

create table products (
    product_id int primary key,
    product_name varchar(100) not null,
    category varchar(50),
    price decimal(10,2),
    stock_quantity int,
    added_date date
);

insert into products values
(1, 'Laptop', 'Electronics', 999.99, 50, '2023-01-15'),
(2, 'Smartphone', 'Electronics', 699.99, 100, '2023-02-10'),
(3, 'Desk Chair', 'Furniture', 149.99, 30, '2023-03-05'),
(4, 'Coffee Maker', 'Appliances', 89.99, 20, '2023-04-12'),
(5, 'Bluetooth Speaker', 'Electronics', 49.99, 75, '2023-05-20');

select * from products;


-- 2. categories table

create table categories (
    category_id int primary key,
    category_name varchar(50)
);

insert into categories values
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Appliances');

select * from categories;


-- 3. customers table

create table customers (
    customer_id int primary key,
    name varchar(100),
    email varchar(100) unique,
    phone_number varchar(15),
    address varchar(255),
    registration_date date
);

insert into customers values
(1, 'raha', 'raha.doe@example.com', '123-456-7890',
'123 Main St, City, State 12345', '2023-01-15'),

(2, 'mina', 'mina.smith@example.com', '098-765-4321',
'456 Oak Ave, Town, State 67890', '2023-02-20');

select * from customers;


-- 4. orders table

create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    status varchar(30)
);

insert into orders values
(1, 1, '2023-01-15', 2149.97, 'Delivered'),
(2, 2, '2023-02-20', 699.99, 'Delivered'),
(3, 1, '2023-03-05', 269.97, 'Pending');

select * from orders;


-- 5. order_items table

create table order_items (
    order_item_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    subtotal decimal(10,2)
);

insert into order_items values
(1, 1, 1, 2, 1999.98),
(2, 1, 3, 1, 149.99),
(3, 2, 2, 1, 699.99),
(4, 3, 4, 3, 269.97);

select * from order_items;


-- 6. payments table

create table payments (
    payment_id int primary key,
    order_id int,
    payment_date date,
    amount decimal(10,2),
    payment_method varchar(50),
    payment_status varchar(30)
);

insert into payments values
(1, 1, '2023-01-16', 2149.97, 'Credit Card', 'Completed'),
(2, 2, '2023-02-21', 699.99, 'PayPal', 'Completed'),
(3, 3, '2023-03-06', 269.97, 'Bank Transfer', 'Pending');

select * from payments;


-- 7. sippings table

create table sippings (
    shipping_id int primary key,
    order_id int,
    shipping_date date,
    delivery_date date,
    shipping_status varchar(30)
);

insert into sippings values
(1, 1, '2023-01-17', '2023-01-20', 'Delivered'),
(2, 2, '2023-02-22', '2023-02-25', 'Delivered'),
(3, 3, '2023-03-07', null, 'In Transit');

select * from sippings;


-- Q1. INSERT, UPDATE AND DELETE

insert into products values (6, 'Wireless Mouse', 'Electronics', 29.99, 150, '2023-06-01');

insert into customers values (3, 'veena', 'veena.johnson@example.com', '555-1234', '789 Pine St, City, State 12345', '2023-06-01');

insert into orders values (4, 3, '2023-06-01', 89.97, 'Pending');

insert into order_items values (5, 4, 6, 3, 89.97);

update products set stock_quantity = stock_quantity - 3 where product_id = 6;

delete from sippings where day(shipping_date) < 30;

select * from products;
select * from customers;
select * from orders;
select * from order_items;


-- Q2. WHERE, ORDER BY, GROUP BY AND HAVING

select * from orders where order_date >= curdate() - interval 6 month;

select product_name, price from products order by price desc limit 5;

select customer_id, count(order_id) as total_orders from orders group by customer_id having count(order_id) > 3;


-- Q3. AND, OR AND DISTINCT

select o.* from orders o join payments p on o.order_id = p.order_id where o.status = 'Pending' and p.payment_status = 'Paid';

select * from products where stock_quantity < 0;

select distinct c.* from customers c left join orders o on c.customer_id = o.customer_id left join order_items oi on o.order_id = oi.order_id left join products p on oi.product_id = p.product_id where c.registration_date >= '2023-01-01' or oi.quantity * p.price > 10000;


-- Q4. SORTING AND AGGREGATE FUNCTIONS

select * from products order by price desc;

select customer_id, count(order_id) as total_orders from orders group by customer_id;

select p.product_name, sum(oi.quantity) as total_quantity_sold from products p join order_items oi on p.product_id = oi.product_id group by p.product_id, p.product_name order by total_quantity_sold desc limit 5;


-- Q5. COUNT AND AVG

select count(*) as total_customers from customers;

select avg(order_total) as average_order_value from (select order_id, sum(subtotal) as order_total from order_items group by order_id) as order_totals;


-- Q6. ALTER TABLE AND FOREIGN KEY

alter table orders add constraint fk_customer foreign key (customer_id) references customers(customer_id);

alter table order_items add constraint fk_order foreign key (order_id) references orders(order_id);

alter table order_items add constraint fk_product foreign key (product_id) references products(product_id);


-- Q7. SQL JOINS

select p.product_name, c.category_name from products p inner join categories c on p.category = c.category_name;

select c.customer_id, c.name from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null;

select s.shipping_id, s.shipping_date, s.delivery_date, o.order_id from sippings s right join orders o on s.order_id = o.order_id where s.shipping_status = 'Delivered';

select c.customer_id, c.name from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null union select c.customer_id, c.name from customers c right join orders o on c.customer_id = o.customer_id where c.customer_id is null;


-- Q8. SUBQUERIES

select * from orders where customer_id in (select customer_id from customers where registration_date > '2022-12-31');

select customer_id, sum(total_amount) as total_spent from orders group by customer_id having sum(total_amount) = (select max(total_spent) from (select sum(total_amount) as total_spent from orders group by customer_id) as temp);

select * from products where product_id not in (select product_id from order_items);


-- Q9. DATE FUNCTIONS

select month(order_date) as order_month, count(order_id) as total_orders from orders group by month(order_date);

select order_id, shipping_date, delivery_date, datediff(delivery_date, shipping_date) as delivery_days from sippings;

select order_id, date_format(order_date, '%d-%m-%Y') as formatted_date from orders;


-- Q10. STRING FUNCTIONS

select trim(name) as name from customers;

select trim(name) as customer_name from customers;

select customer_id, name, coalesce(nullif(trim(email), ''), 'Not Provided') as email from customers;


-- Q11. WINDOW FUNCTIONS

select customer_id, total_spent, rank() over (order by total_spent desc) as customer_rank from (select customer_id, sum(total_amount) as total_spent from orders group by customer_id) as temp;

select order_month, monthly_revenue, sum(monthly_revenue) over (order by order_month) as cumulative_revenue from (select date_format(order_date, '%Y-%m') as order_month, sum(total_amount) as monthly_revenue from orders group by date_format(order_date, '%Y-%m')) as temp;

select order_id, order_date, count(order_id) over (order by order_date, order_id rows between unbounded preceding and current row) as running_total from orders;


-- Q12. CASE STATEMENT

select customer_id, sum(total_amount) as total_spent, case when sum(total_amount) > 50000 then 'Gold' when sum(total_amount) between 20000 and 50000 then 'Silver' else 'Bronze' end as loyalty_status from orders group by customer_id;

select p.product_id, p.product_name, sum(oi.quantity) as total_sold, case when sum(oi.quantity) > 500 then 'Best Seller' when sum(oi.quantity) between 200 and 500 then 'Popular' else 'Regular' end as product_category from products p inner join order_items oi on p.product_id = oi.product_id group by p.product_id, p.product_name;
