CREATE DATABASE IF NOT EXISTS Session02_Analysis_Phone;
USE Session02_Analysis_Phone;

DROP TABLE IF EXISTS Users;

/* PHÂN TÍCH LOGIC:
- Vấn đề: Dùng INT cho số điện thoại sẽ làm mất số 0 ở đầu (Ví dụ: 098 -> 98).
- Giải pháp: Chuyển sang VARCHAR(15) để lưu trữ trọn vẹn định dạng số điện thoại, 
  kể cả số 0 ở đầu hoặc các ký tự đặc biệt như dấu + (mã vùng).
*/

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    UserName VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) NOT NULL
);