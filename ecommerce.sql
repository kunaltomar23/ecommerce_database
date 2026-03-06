-- CREATING A EMMORCE DATABASE SYSTEM
create database ecom;
use ecom;

-- CREATING TABLES CART, CUSTOMER, PAYMENT, SELLER, PRODUCT, ITEM
create table cart(
	cart_id varchar(20) primary key
);
create table customer(
	cust_id varchar(20) primary key,
    name varchar(20),
    phone int,
    pincode int,
    cart_id varchar(20),
    foreign key(cart_id) references cart(cart_id) on delete cascade
);
create table payment(
	pay_id varchar(20) primary key,
    pay_date date,
    total_amount double,
    cust_id varchar(20),
    cart_id varchar(20),
    foreign key (cust_id) references customer(cust_id) on delete cascade,
    foreign key (cart_id) references cart(cart_id) on delete cascade
);
create table seller(
	seller_id varchar(20) primary key,
    name varchar(20),
    phone int
);
create table product(
	product_id varchar(20) primary key,
    type varchar(20),
    Color varchar(20),
    seller_id varchar(20),
    foreign key (seller_id) references seller(seller_id) on delete cascade
);
create table item(
	cart_id varchar(20),
    product_id varchar(20),
    quantity int,
    date_added date,
    foreign key (cart_id) references cart(cart_id) on delete cascade,
    foreign key (product_id) references product(product_id) on delete cascade
);



-- INSERTING VALUES INTO THE TABLE
insert into cart values 
('D01'),('D02'),('D03'),('D04'),('D05'),('D06'),('D07'),('D08');
select * from cart;

insert into customer values
('101','Kunal',91,001,'D01'),
('102','Jay',92,002,'D02'),
('103','Joy',93,003,'D03'),
('104','Rahul',94,004,'D04'),
('105','Ansh',95,005,'D05'),
('106','Sameer',96,006,'D06'),
('107','Pramit',97,007,'D07'),
('108','Mahak',98,008,'D08');
select * from customer;

insert into payment values
('P01','2025-01-25', 1000, '101','D01'),
('P02','2025-02-02', 1145, '105','D05'),
('P03','2025-03-23', 2050, '101','D01'),
('P04','2025-04-11', 4099, '108','D08'),
('P05','2025-04-15', 4199, '104','D04');
select * from payment;

insert into seller values
('S01','Amit', 673),
('S02','Deepu', 606),
('S03','Gullu', 672),
('S04','Mohit', 663);
select * from seller;

insert into product values
('F01', 'Electric','Black','S01'),
('F02', 'Clothes','Green','S03'),
('F03', 'Decor','Pink','S01'),
('F04', 'Soap','Orange','S04'),
('F05', 'Accessory','Blue','S03');
select * from product;

insert into item values
('D01', 'F03', 1, '2025-01-20'),
('D03', 'F04', 5, '2025-02-01'),
('D06', 'F02', 4, '2025-03-20'),
('D08', 'F01', 3, '2025-04-02'),
('D05', 'F01', 3, '2025-04-15');
select * from item;


-- PERFORMING QUERIES
-- 1.Show All Customers With Their Cart ID
select c.cust_id, c.name, c.cart_id
from customer as c
join cart ca
on c.cart_id= ca.cart_id;

-- 2.Show Products Added in Each Cart
select i.cart_id,p.product_id, p.type, i.quantity
from item as i
join product as p
on i.product_id= p.product_id;

-- 3.Show Customer Name With Products in Their Cart
select c.cust_id, c.name, p.product_id, p.type, i.cart_id
from customer as c
join item as i
on c.cart_id= i.cart_id
join product as p
on i.product_id= p.product_id;

-- 4.Show Total Quantity of Products in Each Cart
select cart_id, sum(quantity) as total
from item
group by cart_id;

-- 5.Show Seller and Their Products
select s.seller_id, s.name, p.product_id, p.type
from seller as s
join product as p
on s.seller_id=p.seller_id;

-- 6.Find Total Amount Paid By Each Customer
select cust_id, sum(total_amount) as Total
from payment
group by cust_id;

-- 7.Find the Customer Who Spent the Most
select cust_id, sum(total_amount) as total_spent
from payment 
group by cust_id
order by total_spent
limit 1;

-- 8.Find Products Added After a Certain Date
select product_id, date_added
from item
where date_added>'2025-03-01';

-- 9.Find Products Sold By Each Seller (Count)
select seller_id , count(product_id) as total_sold
from product
group by seller_id;

-- 10.Find Customers Who Made Payments
select c.name, p.pay_id,p.total_amount
from customer as c
join payment as p
on c.cust_id = p.cust_id;






