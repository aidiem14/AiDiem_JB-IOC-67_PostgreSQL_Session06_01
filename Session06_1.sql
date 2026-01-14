create table products (
	id serial primary key,
	name varchar(100),
	category varchar(50),
	price numeric(10,2),
	stock int
);

--Thêm 5 sản phẩm vào bảng
insert into products (name, category, price, stock) values
('Ghế sofa', 'Nội thất', 15000000, 10),
('Bàn đá cẩm thạch', 'Nội thất', 10000000, 5),
('Bóng đèn led', 'Điện Tử', 1000000, 8),
('Bàn ủi', 'Điện Tử', 8000000, 9),
('Giường đôi', 'Nội thất', 11000000, 2);

-- Hiển thị danh sách toàn bộ sản phẩm
select * from products;

-- Hiển thị 3 sản phẩm có giá cao nhất
select * from products order by price DESC limit 3;

-- Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
select * from products where category = 'Điện Tử' and price < 10000000;

-- Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select * from products order by stock ASC;