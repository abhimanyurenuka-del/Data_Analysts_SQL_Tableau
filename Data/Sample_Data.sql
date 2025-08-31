create table testschema.salesdata(
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    region NVARCHAR(50),
    product NVARCHAR(100),
    category NVARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    salesperson NVARCHAR(50)
)

INSERT INTO TestSchema.salesdata (sale_id, sale_date, region, product, category, quantity, unit_price, salesperson)
VALUES
(1, '2025-01-05', 'North', 'Laptop', 'Electronics', 3, 45000.00, 'Anita'),
(2, '2025-01-06', 'South', 'Mouse', 'Electronics', 10, 500.00, 'Ravi'),
(3, '2025-01-07', 'East', 'Shirt', 'Clothing', 5, 800.00, 'Priya'),
(4, '2025-01-08', 'West', 'Shoes', 'Footwear', 2, 2000.00, 'Suresh'),
(5, '2025-01-08', 'North', 'Laptop', 'Electronics', 1, 45000.00, 'Anita'),
(6, '2025-01-09', 'South', 'Fan', 'Home Appliances', 4, 2500.00, 'Ravi'),
(7, '2025-01-10', 'East', 'Mixer', 'Home Appliances', 1, 3000.00, 'Priya'),
(8, '2025-01-11', 'West', 'Jeans', 'Clothing', 6, 1500.00, 'Suresh'),
(9, '2025-01-12', 'North', 'Shirt', 'Clothing', 8, 800.00, 'Anita'),
(10, '2025-01-13', 'South', 'Shoes', 'Footwear', 3, 2000.00, 'Ravi'),
(11, '2025-01-14', 'East', 'Laptop', 'Electronics', 2, 45000.00, 'Priya'),
(12, '2025-01-15', 'West', 'Fan', 'Home Appliances', 5, 2500.00, 'Suresh'),
(13, '2025-01-16', 'North', 'Mixer', 'Home Appliances', 2, 3000.00, 'Anita'),
(14, '2025-01-17', 'South', 'Jeans', 'Clothing', 4, 1500.00, 'Ravi'),
(15, '2025-01-18', 'East', 'Mouse', 'Electronics', 15, 500.00, 'Priya'),
(16, '2025-01-19', 'West', 'Laptop', 'Electronics', 1, 45000.00, 'Suresh'),
(17, '2025-01-20', 'North', 'Shoes', 'Footwear', 2, 2000.00, 'Anita'),
(18, '2025-01-21', 'South', 'Shirt', 'Clothing', 7, 800.00, 'Ravi'),
(19, '2025-01-22', 'East', 'Fan', 'Home Appliances', 3, 2500.00, 'Priya'),
(20, '2025-01-23', 'West', 'Mixer', 'Home Appliances', 4, 3000.00, 'Suresh');
