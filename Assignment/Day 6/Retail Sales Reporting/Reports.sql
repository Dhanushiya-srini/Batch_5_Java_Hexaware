create database Retail_Sales;
use Retail_Sales;

create table Customers (
    Customer_ID int primary key,
    Customer_Name varchar(50),
    City varchar(30),
    Email varchar(50),
    Phone varchar(15)
);

create table Products (
    Product_ID int primary key,
    Product_Name varchar(50),
    Category varchar(30),
    Price decimal(10,2)
);

create table Orders (
    Order_ID int primary key,
    Customer_ID int,
    Order_Date date,
    foreign key (Customer_ID) references Customers(Customer_ID)
);

create table Order_Items (
    Item_ID int primary key,
    Order_ID int,
    Product_ID int,
    Quantity int,
    foreign key (Order_ID) references Orders(Order_ID),
    foreign key (Product_ID) references Products(Product_ID)
);

create table Payments (
    Payment_ID int primary key,
    Order_ID int,
    Payment_Date date,
    Payment_Status varchar(20),
    Amount decimal(10,2),
    foreign key (Order_ID) references Orders(Order_ID)
);

insert into Customers values
(01, 'Arun', 'Salem', 'arun@gmail.com', '9876543210'),
(02, 'Priya', 'Chennai', 'priya@gmail.com', '9876543211'),
(03, 'Karthik', 'Coimbatore', 'karthik@gmail.com', '9876543212'),
(04, 'Divya', 'Salem', 'divya@gmail.com', '9876543213'),
(05, 'Rahul', 'Chennai', 'rahul@gmail.com', '9876543214'),
(06, 'Sneha', 'Madurai', 'sneha@gmail.com', '9876543215'),
(07, 'Vijay', 'Coimbatore', 'vijay@gmail.com', '9876543216'),
(08, 'Meena', 'Erode', 'meena@gmail.com', '9876543217');

insert into Products values
(01, 'Laptop', 'Electronics', 50000),
(02, 'Mobile', 'Electronics', 20000),
(03, 'Headphones', 'Electronics', 2000),
(04, 'Shoes', 'Fashion', 3000),
(05, 'Watch', 'Fashion', 5000),
(06, 'Chair', 'Furniture', 4000),
(07, 'Table', 'Furniture', 7000),
(08, 'Bag', 'Fashion', 1500);

insert into Orders values
(01, 01, '2026-01-05'),
(02, 02, '2026-01-10'),
(03, 01, '2026-01-15'),
(04, 03, '2026-02-02'),
(05, 04, '2026-02-10'),
(06, 01, '2026-02-15'),
(07, 02, '2026-03-01'),
(08, 05, '2026-03-05'),
(09, 03, '2026-03-10'),
(10, 01, '2026-03-15'),
(11, 06, '2026-04-01'),
(12, 02, '2026-04-05'),
(13, 04, '2026-04-10'),
(14, 07, '2026-04-15'),
(15, 05, '2026-05-01');

insert into Order_Items values
(01, 01, 01, 1),
(02, 01, 03, 2),
(03, 02, 02, 1),
(04, 02, 08, 2),
(05, 03, 04, 2),
(06, 03, 05, 1),
(07, 04, 01, 1),
(08, 04, 06, 2),
(09, 05, 02, 2),
(10, 05, 03, 1),
(11, 06, 07, 1),
(12, 06, 08, 2),
(13, 07, 01, 1),
(14, 07, 04, 1),
(15, 08, 05, 2),
(16, 08, 06, 1),
(17, 09, 02, 1),
(18, 09, 03, 3),
(19, 10, 01, 1),
(20, 10, 07, 1),
(21, 11, 08, 3),
(22, 11, 04, 1),
(23, 12, 02, 2),
(24, 12, 05, 1),
(25, 13, 06, 2),
(26, 13, 07, 1),
(27, 14, 03, 2),
(28, 14, 08, 1),
(29, 15, 01, 1),
(30, 15, 05, 2);

insert into Payments values
(01, 01, '2026-01-05', 'Paid', 54000),
(02, 02, '2026-01-10', 'Paid', 23000),
(03, 03, '2026-01-15', 'Paid', 11000),
(04, 04, '2026-02-02', 'Paid', 58000),
(05, 05, '2026-02-10', 'Paid', 42000),
(06, 06, '2026-02-15', 'Paid', 10000),
(07, 07, '2026-03-01', 'Pending', 53000),
(08, 08, '2026-03-05', 'Paid', 14000),
(09, 09, '2026-03-10', 'Paid', 26000),
(10, 10, '2026-03-15', 'Paid', 57000),
(11, 11, '2026-04-01', 'Pending', 7500),
(12, 12, '2026-04-05', 'Paid', 45000),
(13, 13, '2026-04-10', 'Paid', 15000);
select * from orders;
select *from order_items;
select * from products;
select * from payments;
select * from customers;

select p.product_id, p.product_name,
sum(p.price * oi.quantity) as Total_Revenue
from Products p
join Order_Items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by Total_Revenue desc
limit 5;

select c.customer_id,c.customer_name, count(o.order_id) as Ordercount from customers c
join orders o on o.customer_id = c.customer_id
group by c.customer_id having ordercount > 3;

select * from orders o
left join payments p on p.order_id = o.order_id
where p.payment_id is null;

select * from customers c
left join orders o on c.customer_id = o.customer_id
where o.order_id is null;

select p.category ,sum(p.price * oi.quantity) as Revenue from products p
join order_items oi on oi.product_id = p.product_id
group by p.category;


select o.order_date,
sum(p.price * oi.quantity) as Total_Sales
from Orders o
join Order_Items oi on o.order_id = oi.order_id
join Products p on oi.product_id = p.product_id
group by o.order_date
order by Total_Sales desc
limit 1;

select upper(customer_name) as Customer_Name,
concat(customer_name, ' - ', city) as Customer_Details
from Customers;

select order_id, order_date, datediff(now(), order_date) as Days_Passed from Orders;

select order_id, date_format(order_date, '%d-%M-%Y') as Formatted_Date from Orders;

select product_name, round(price, 2) as Product_Price from Products;