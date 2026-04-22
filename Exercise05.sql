CREATE DATABASE EWalletDB;
USE EWalletDB;

CREATE TABLE Wallets (
    WalletID INT PRIMARY KEY,
    CustomerID INT NOT NULL UNIQUE, 
    Balance DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (Balance >= 0)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    WalletID INT NOT NULL,
    TransactionDate DATETIME NOT NULL DEFAULT GETDATE(),
    TransactionType NVARCHAR(20) NOT NULL CHECK (TransactionType IN ('Deposit','Withdraw','Payment')),
    Amount DECIMAL(18,2) NOT NULL CHECK (Amount > 0),
    Status NVARCHAR(20) NOT NULL CHECK (Status IN ('Pending','Success','Failed')),
    FOREIGN KEY (WalletID) REFERENCES Wallets(WalletID)
);