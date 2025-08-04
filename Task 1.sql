-- Domain Is the Ecommerce Website
-- create Database EcommerceDB ;
-- use EcommerceDB
 /*Entities
Customer – Stores customer information

Category – Categories for products

Product – Items available for sale

Orders – Customer order records

OrderItems – Products in each order

Payment – Payment details for orders

 Relationships
A Customer can place many Orders (One-to-Many)

An Order can contain multiple OrderItems (One-to-Many)

Each OrderItem is linked to one Product (Many-to-One)

A Product belongs to one Category (Many-to-One)

Each Order has one Payment (One-to-One) */

-- Customer Table
create table Customer(
Customer_id int auto_increment primary key, 
name varchar(150) not null,Email varchar(100) unique not null,phone varchar(20),
Address text);
-- Category Table
create table Category(CategoryId int auto_increment primary key,
CategoryName varchar(100) not null);

-- Table Product 
CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,ProductName VARCHAR(100) NOT NULL,
  Price DECIMAL(10,2) NOT NULL,
    Stock INT DEFAULT 0,
     CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

-- Orders Table 
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,OrderDate DATE NOT NULL,
    Customer_id INT,TotalAmount DECIMAL(10,2),
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);

--  OrdersItem Table 

CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,OrderID INT,
    ProductID INT,Quantity INT NOT NULL,Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- Payment Table
CREATE TABLE Payment (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,OrderID INT,PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


 


