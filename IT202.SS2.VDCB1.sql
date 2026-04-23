/*Lỗi 1: Tại sao tiền bị lệch? (Cột Price)
DECIMAL(18, 2) tính giảm giá 15% hay chia thuế, máy tính sẽ ra các con số lẻ dài ngoằng như 1.333333.... 
Vì chỉ cho phép giữ lại 2 số lẻ, máy tính sẽ tự động chặt bỏ hoặc làm tròn phần còn lại.
TEXT Dữ liệu kiểu này được lưu ở một "kho riêng" bên ngoài bảng chính để tìm và nạp dữ liệu từ kho đó vào RAM, khiến hệ thống chậm và nhanh đầy bộ nhớ.
*/

CREATE DATABASE productsbase;

USE productsbase;

drop table PRODUCTS;

CREATE TABLE PRODUCTS (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(255) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Description TEXT
);
