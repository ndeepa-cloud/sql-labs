
-- Simple schema for practice
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name VARCHAR(50),
  City VARCHAR(50)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(50),
  Price DECIMAL(10,2)
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  ProductID INT,
  Qty INT,
  OrderDate DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Sample data
INSERT INTO Customers VALUES (1,'Alice','Murray'),(2,'Bob','Owensboro'),(3,'Cara','Nashville');
INSERT INTO Products VALUES (10,'Notebook',3.50),(11,'Pencil',0.99),(12,'Backpack',25.00);
INSERT INTO Orders VALUES (100,1,12,1,'2025-08-12'),(101,1,10,3,'2025-08-13'),
                          (102,2,11,10,'2025-08-13'),(103,3,12,2,'2025-08-14');
