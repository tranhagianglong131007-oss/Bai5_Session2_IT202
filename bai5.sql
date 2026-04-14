/*
Các kịch bản rủi ro (nhập liệu sai)

Một khách hàng tạo nhiều ví
=> Vi phạm quy định: mỗi khách hàng chỉ có 1 ví duy nhất.

Số dư ví bị âm
=> Ví dụ hệ thống ghi Balance = -50000.

Giao dịch có số tiền âm hoặc bằng 0
=> Ví dụ nhập Amount = -100000.


*/
CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY,
    CustomerID INT UNIQUE,
    Balance DECIMAL(10,2) NOT NULL DEFAULT 0
);
CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY,
    WalletID INT NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    CreatedAt DATE DEFAULT (CURRENT_DATE),
    
    FOREIGN KEY (WalletID) REFERENCES WALLETS(WalletID),
    CHECK (Amount > 0)
);