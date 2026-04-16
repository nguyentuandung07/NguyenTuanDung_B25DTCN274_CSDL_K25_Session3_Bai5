CREATE DATABASE Session03_Bai5;

USE Session03_Bai5;

CREATE TABLE USERS (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    UserName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
)

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL
)

CREATE TABLE CARD_ITEMS (
    CardItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES USERS (UserID),
    FOREIGN KEY (ProductID) REFERENCES PRODUCTS (ProductID)
);

INSERT INTO
    USERS (UserName, Email)
VALUES (
        'Nguyen Van A',
        'nguyen.van.a@example.com'
    );

INSERT INTO
    PRODUCTS (ProductName, Price)
VALUES ('Milk', 1500.00);

INSERT INTO
    CARD_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 1, 1);

SELECT * FROM CARD_ITEMS;

UPDATE CARD_ITEMS
SET
    Quantity = Quantity + 1
WHERE
    UserID = 1
    AND ProductID = 1;

UPDATE CARD_ITEMS SET Quantity = 5 WHERE CardItemID = 1;

DELETE FROM CARD_ITEMS WHERE CardItemID = 1;