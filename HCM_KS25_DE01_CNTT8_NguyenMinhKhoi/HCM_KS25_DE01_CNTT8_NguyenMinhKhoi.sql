CREATE DATABASE sales_management;
USE sales_management;
DROP DATABASE sales_management;

CREATE TABLE products(
	product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_brand VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL 
);

CREATE TABLE customers(
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    address VARCHAR(100) NOT NULL
);

CREATE TABLE order_product( 
	order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL CHECK(total > 0),
    customer_id INT,
    CONSTRAINT FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_detail(
	purchase_quantity INT NOT NULL,
    selling_price DECIMAL(10,2),
    product_id INT,
    CONSTRAINT FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SET SQL_SAFE_UPDATES = 0;

-- thêm cột ghi chú vào bảng order
ALTER TABLE order_product ADD note VARCHAR(100) NOT NULL;

-- Đổi tên cột Hãng sản xuất thành Nha San Xuat.
ALTER TABLE products(product_brand) RENAME nha_san_xuat;

-- xóa bảng order_detail và order_product
DROP TABLE order_product;
DROP TABLE order_detail;

-- thêm dữ liệu vào bảng
INSERT INTO products(product_name,product_brand, price, stock)
VALUES ("iphone12","apple", 12000000,15),
		("iphone14","apple", 15000000,4),
        ("oppo reno","oppo",10000000,20),
        ("jean shirt","A", 950000,15),
        ("MacBook Air M2","apple", 20000000,9);

        
INSERT INTO customers(customer_name,email,phone_number,address)
VALUES ("Nguyen Minh Khoi","nguyenkhoi@gmail.com","0145876328","TP.HCM"),
		("Tran Minh Anh","minhanh@gmail.com","0225698741","TP.HCM"),
        ("Nguyen Van A","nguyenvana@gmail.com","0123456789","HN"),
        ("Tran Van Thien","vanthien@gmail.com",NULL,"TP.HCM"),
        ("Le Thi C","abcdeffej@gmail.com",NULL,"TP.HCM");
        
INSERT INTO order_product(order_date,total,note)
VALUES	("2026-4-25",12000000,"đã bán"),
		("2026-8-26",10000000,"đang giao"),
		("2026-2-13",950000,"chờ xử lý"),
		("2026-4-25",1950000, "đang xử l"),
		("2026-7-25",15000000,"đã giao");
       
INSERT INTO order_detail(purchase_quantity, selling_price)
VALUES	(4,950000),
		(2,950000),
        (3,1000000),
        (1,12000000),
        (2,15000000);
        
-- Tăng giá bán thêm 10% cho tất cả sản phẩm của hãng 'Apple'.
UPDATE products
SET price = price * 0.1 
WHERE product_brand = "apple";

-- Xóa thông tin những khách hàng chưa để lại số điện thoại (SĐT là NULL).
DELETE customers FROM sales_management.customers
WHERE phone_number = NULL;
