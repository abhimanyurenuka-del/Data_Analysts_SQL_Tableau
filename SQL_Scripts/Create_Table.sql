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