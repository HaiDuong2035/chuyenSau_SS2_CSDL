-- `order_id`, `INT`, PRIMARY KEY
-- `order_date`, `DATE`, DEFAULT (CURRENT_DATE())
-- `total_amount`, `DECIMAL(18,2)`, NOT NULL, CHECK(total_amount >= 0)
-- `customer_id`, `INT`, FOREIGN KEY
create database chuyen_sau;
use chuyen_sau;
create table customers (
	customerID int primary key,
    fullname varchar(100) not null,
	email varchar(100) not null unique,
	age int check(age > 0)
);
create table orders (
	order_id int primary key,
    order_date date default (current_date()),
    total_amount decimal(18, 2) not null, check(total_amount >= 0),
    customerID int,
    foreign key (customerID) references customers(customerID)
);