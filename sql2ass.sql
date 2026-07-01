show databases;
use d17;
create table cust(
c_id int primary key,
name varchar(90),
email varchar(90),
address varchar(90));
create table prod(
products_id  int primary key,
product_name varchar(90),
price int,
description text(90));
create table orders(
order_id int primary key,
c_id int, foreign key (c_id) references cust(c_id),
products_id int,  foreign key (products_id) references prod(products_id));

-- customer_id (foreign key referencing the customers table), 
-- product_id (foreign key referencing the products table), order_date, and total_cost);

INSERT INTO cust (c_id, name, email, address)
VALUES (1, 'Sai Varma', 'saivarma@gmail.com', 'Hyderabad');
INSERT INTO cust (c_id, name, email, address)
VALUES (2, 'Rahul', 'rahul@gmail.com', 'Vijayawada');
INSERT INTO cust (c_id, name, email, address)
VALUES (3, 'Anjali', 'anjali@gmail.com', 'Visakhapatnam');
INSERT INTO cust (c_id, name, email, address)
VALUES (4, 'Kiran', 'kiran@gmail.com', 'Guntur');
INSERT INTO cust (c_id, name, email, address)
VALUES (5, 'Priya', 'priya@gmail.com', 'Tirupati');
INSERT INTO prod VALUES
(101, 'Laptop', 55000, '15.6 inch Intel i5 Laptop'),
(102, 'Smartphone', 18000, 'Android Mobile Phone'),
(103, 'Headphones', 2500, 'Wireless Bluetooth Headphones'),
(104, 'Smart Watch', 4500, 'Fitness Smart Watch'),
(105, 'Keyboard', 1200, 'Mechanical USB Keyboard');
INSERT INTO orders VALUES
(1, 1, 101),
(2, 2, 102),
(3, 3, 103),
(4, 4, 104),
(5, 5, 105);
select * from orders;
select * from cust;
select * from prod;


