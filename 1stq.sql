create database task3;
use task3;
create table products (productId INT PRIMARY KEY,PRODUCTNAME VARCHAR(50),category VARCHAR(20),price INT,stock INT,rating decimal(2,1),discount INT);
INSERT INTO products VALUES
(101, 'Samsung Phone', 'Electronics', 25000, 15, 4.5, 10),
(102, 'Nike Shoes', 'Fashion', 3500, 25, 4.2, 15),
(103, 'Apple iPhone', 'Electronics', 75000, 8, 4.8, NULL),
(104, 'Puma T-Shirt', 'Fashion', 1200, 40, 3.9, 20),
(105, 'Dell Laptop', 'Electronics', 55000, 5, 4.6, 5),
(106, 'Wooden Chair', 'Furniture', 4500, 12, 4.1, NULL),
(107, 'Samsung TV', 'Electronics', 42000, 0, 4.3, 12),
(108, 'Office Table', 'Furniture', 8500, 10, 4.0, 8),
(109, 'Adidas Shoes', 'Fashion', 5000, 18, 4.7, 10),
(110, 'HP Laptop', 'Electronics', 48000, 7, 4.4, NULL);
select * from products;

select productname,price,rating from products where category in("Electronics","fashion")
AND price BETWEEN 3000 AND 60000
AND rating >=4.2 
AND stock >0
ORDER by  rating desc;

select productid, productname,stock from products WHERE stock>0 AND  category NOT IN ("Furniture") ORDER BY price DESC  LIMIT 3;

SELECT min(price)as minmumprice,max(price)as maximum_price,AVG(price) as avg from products where category in ("Electronics") AND Discount IS NOT NULL;

select productid,productname,category,price from products where productname like "S%"
OR productname like "%Laptop"
and stock =0;
 

update products set price=price*1.10
WHERE category="Electronics"
AND rating >4.4
AND (discount is null OR discount < 10);

DELETE from products WHERE stock=0
OR(rating <4.0
AND price > 1500)

