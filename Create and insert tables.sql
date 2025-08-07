create database mysql;
use mysql;
show databases;
show tables;
select * from user;
create database myntra;
use myntra;
CREATE TABLE User (
    user_id INT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number char(15),
    password VARCHAR(100) NOT NULL);
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50),
    brand VARCHAR(50));

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount FLOAT NOT NULL,
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES User(user_id));

CREATE TABLE OrderItem (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price FLOAT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id));

INSERT INTO User VALUES
(1, 'Vihaan','Rathod','vihaan@gmail.com', 9876543210,'password123'),
(2, 'Arjun','Singh','arjun@gmail.com',876543210,'password456'),
(3, 'Rohan','Singh','rohan@yahoo.com','+91-9876664531', 'password789'),
(4, 'Saanvi','Reddy','saanvi@gamil.com','7666453111', 'password101112'),
(5, 'Pranav','Sai','pranav@yahoo.com', '+91-7876664533','password131415'),
(6, 'Diya','Antony','diya@gmail.com', '7876664531','password161718'),
(7, 'Aadhya','Reddy','aadhya@gmail.com','+91-7776664531','password192021'),
(8, 'Siddharth','Shetty','siddharth@gmail.com', '776664531','password222324'),
(9, 'Nikhil','Sharma','nikhil@gmail.com','886664532','password252627'),
(10, 'Krishna','Reddy','krishna@gmail.com','+91-8886664535','password282930'),
(11, 'Viraj','Nair','viraj@gmail.com', '91-8766745345','password313233'),
(12, 'Neha','Nair','neha@gmail.com','91-976684539','password343536'),
(13, 'Sahana','Singh','sahana@gmail.com','91-976684566','password373839'),
(14, 'Kavya','Reddy','kavya@gmail.com', '26686539','password404142'),
(15, 'Ishanvi','Gowda','ishanvi.j@gmail.com', '9146684539','password434445'),
(16, 'Ravi','Gowda','ravi@gmail.com', null,'password1212');

INSERT INTO Product (product_id, name, description, price, category, brand) VALUES
(1, 'Slim Fit Jeans', 'Blue slim fit jeans for men', 1500, 'Clothing', 'Levis'),
(2, 'Printed T-shirt', 'Cotton t-shirt with graphic print', 2000, 'Clothing', 'Nike'),
(3, 'Running Shoes', 'Lightweight running shoes for women', 1000, 'Footwear', 'Adidas'),
(4, 'Backpack', 'Waterproof backpack with multiple compartments', 3000, 'Accessories', 'Puma'),
(5, 'Sunglasses', 'Stylish sunglasses with UV protection', 2500, 'Accessories', 'Zara'),
(6, 'Floral Print Dress', 'Flowy dress with floral print', 400, 'Clothing', 'Zara'),
(7, 'Casual Sneakers', 'Canvas sneakers for casual wear', 300, 'Footwear', 'Levis'),
(8, 'Leather Wallet', 'Genuine leather wallet with card slots', 1500, 'Accessories', 'Puma'),
(9, 'T-shirt', 'T-shirt with graphic print', 5000, 'Clothing', 'Hrx'),
(10, 'Smartwatch', 'Fitness tracker with heart rate monitor', 10000, 'Electronics', 'Apple'),
 (11, 'Denim Jacket', 'Classic denim jacket for men', 450, 'Clothing', 'Arrow'),
(12, 'Ankle Boots', 'Leather ankle boots with buckle detail', 1400, 'Footwear', 'Arrow'),
(13, 'Crossbody Bag', 'Chic crossbody bag with chain strap', 1000, 'Accessories', 'Arrow'),
(14, 'Wireless Headphones', 'Bluetooth headphones with noise cancellation', 700, 'Electronics', 'Sony'),
(15, 'Printed Joggers', 'Stretchy Joggers with colorful print', 1200, 'Clothing', 'Hrx'),
(16, 'T-shirt', 'Cotton t-shirt', 2000, 'Clothing', 'Roadster');


INSERT INTO Orders VALUES
(101, 1, "2021-01-10 10:47:20", 2000, 'Pending'), 
(201, 2, "2021-02-12 14:57:33", 1500, 'Shipped'),
(301, 2, "2023-05-14 14:22:33", 7000, 'Delivered'),
(401, 4, "2023-05-14 14:57:33", 1000, 'Pending'),
(501, 3, "2024-01-22 09:40:15", 1000, 'Shipped'),
(601, 6, "2024-02-26 01:34:26", 2000, 'Pending'),
(701, 7, "2024-02-14 19:26:01", 1500, 'Shipped'),
(801, 5, "2024-04-17 17:09:51", 8000, 'Delivered'),
(901, 8, "2024-03-14 14:55:32", 9000, 'Pending'),
(902, 1, "2024-03-14 12:44:30", 5000, 'Shipped'),
(903, 3, "2024-04-16 17:08:51", 1000, 'Pending'),
(904, 9, "2024-04-17 17:08:51", 3000, 'Shipped'),
(905, 9, "2024-04-17 17:09:51", 4000, null),
(906, 9, "2024-04-17 17:08:51", 3000, null);


INSERT INTO OrderItem (order_item_id, order_id, product_id, quantity, price) VALUES
(111, 101, 2, 2, 4000),
(222, 201, 2, 1, 2000),
(333, 101, 3, 1, 1000),
(444, 401, 1, 2, 3000),
(555, 501, 5, 1, 2500),
(666, 301, 2, 2, 4000),
(777, 201, 4, 1, 3000),
(888, 601, 8, 1, 1500),
(999, 801, 7, 2, 300),
(9990, 701, 6, 1, 400),
(9991, 901, 9, 2, 10000),
(9992, 101, 10, 1, 10000),
(9993, 601, 11, 1, 450),
(9994, 801, 12, 2, 2800),
(9995, 701, 16, 1, 2000);
select * from user;
select * from Product;
select * from Orders;
select * from orderitem;
create database company;
use company;


CREATE TABLE DEPARTMENT
(
D_ID INT,
D_NAME VARCHAR(20) NOT NULL, 
CONSTRAINT DEPRT_ID_PK PRIMARY KEY (D_ID));


INSERT INTO DEPARTMENT VALUES (20,'TRAINING');
INSERT INTO DEPARTMENT VALUES (21,'SALES');
INSERT INTO DEPARTMENT VALUES (22,'DIGITAL MARKETING');
INSERT INTO DEPARTMENT VALUES (23,'OPERATIONS');
INSERT INTO DEPARTMENT VALUES (24,'CREATIVE TEAM');
INSERT INTO DEPARTMENT VALUES (25,'BUssiness Dev');
INSERT INTO DEPARTMENT VALUES (26,'FINANCE');

CREATE TABLE EMPLOYEE
(E_ID int, 
E_FNAME VARCHAR(15) NOT NULL,
E_LNAME VARCHAR(15) NOT NULL,
E_EMAIL VARCHAR(25),
E_PHONE_NO int,
HIRE_DATE DATE NOT NULL, 
SALARY FLOAT, 
COMMISSION_PCT FLOAT,
D_ID INT,
CONSTRAINT EMPL_EMP_ID_PK PRIMARY KEY (E_ID),
CONSTRAINT EMP_DEPAT_FK FOREIGN KEY (D_ID) REFERENCES DEPARTMENT(D_ID));

INSERT INTO EMPLOYEE VALUES (1,'Michael','Smith','michael@gmail.com',9997766,'2012-03-29',34000.00,1.0,22);
INSERT INTO EMPLOYEE VALUES (2,'William','taylor','william@gmail.com',77665522,'2012-05-25',45000.00,2.0,23);
INSERT INTO EMPLOYEE VALUES (3,'Richard','Miller','richard@gmail.com',876297,'2012-04-19',55000.00,0.4,24);
INSERT INTO EMPLOYEE VALUES (4,'Joseph','K','joseph@gmail.com',66554433,'2013-02-27',36000.00,0.5,22);
INSERT INTO EMPLOYEE VALUES (5,'John','Williams','john@gmail.com',7456465,'2010-12-15',18000.00,1.5,25);
INSERT INTO EMPLOYEE VALUES (6,'Thomas','Raj','thomas@gmail.com',9575673,'2010-08-25',85000.00,0.6,26);
INSERT INTO EMPLOYEE VALUES (7,'Andy','Smith','andy@gmail.com',8579452,'2012-08-28',28500.00,0.9,22);
INSERT INTO EMPLOYEE VALUES (8,'Aaron','Samuels','araon@gmail.com',5423424,'2014-06-24',12000.00,5.5,26);
INSERT INTO EMPLOYEE VALUES (9,'Adam','Sam','adam@gmail.com',325674,'2015-04-16',53000.00,1.2,26);
INSERT INTO EMPLOYEE VALUES (10,'Nancy','A','nancy@gmail.com',3453424,'2016-10-25',53000.00,1.2,22);
INSERT INTO EMPLOYEE VALUES (11,'Madavan','Manish','madavan@gmail.com',4353213,'2016-12-30',25000.00,0.3,21);
INSERT INTO EMPLOYEE VALUES (12,'Jennifer','Anderson','jenni@gmail.com',12342231,'2018-09-27',45500.00,0.2,21);
INSERT INTO EMPLOYEE VALUES (13,'Mamatha','T','mamatha@gmail.com',53434334,'2019-07-25',46000.00,1.2,21);
INSERT INTO EMPLOYEE VALUES (14,'Savitha','Singh','savi@gmail.com',3443333,'2022-03-23',12000.00,0.15,23);
INSERT INTO EMPLOYEE VALUES (15,'Susan','Kumar','mru@gmail.com',322378445,'2023-04-30',19500.00,1.2,25);
select * from department;
select * from Employee;
use myntra;
select * from user;
select * from Product;
select * from Orders;
select * from orderitem;