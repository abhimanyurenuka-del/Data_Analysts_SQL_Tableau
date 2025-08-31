select * from TestSchema.salesdata

select product, category from TestSchema.salesdata
---------------------------------------------------------
select category, product, total_sales   from (
select 
    product , category, sum(quantity*unit_price) as total_sales , 
    rank() over (partition by  category order by sum(quantity*unit_price) desc ) as rnk from
 testschema.salesdata 
group by category, product ) t 
where rnk <= 3;
---------------------------------------------------------
SELECT category, product, total_sales
FROM (
    SELECT 
        product,
        category,
        SUM(quantity*unit_price) AS total_sales,
        RANK() OVER (
            PARTITION BY category
            ORDER BY SUM(quantity*unit_price) DESC
        ) AS rnk
    FROM testschema.salesdata
    GROUP BY category, product
) t
WHERE rnk <=4;
------------------------------------------------------------------

select  top 3 product, category, sum(unit_price*quantity) as total_sales from testschema.salesdata
group by product, category
order by sum(unit_price*quantity) desc

select * from  TestSchema.salesdata where region = 'North'

select product from TestSchema.salesdata where sale_date > '2025-01-10'

select region, sum(quantity * unit_price) as [total sales amount] from TestSchema.salesdata 
group by region

------------Find the total quantity sold for each product.---------------
select product,sum(quantity) from TestSchema.salesdata 
group by product

------------Show the highest unit price in the table.-----------------
select max(unit_price) from TestSchema.salesdata 

---------Find the cheapest product in Electronics category.-----------
SELECT TOP 1 
    product,
    category,
    unit_price
FROM 
    TestSchema.salesdata
WHERE 
    category = 'Electronics'
ORDER BY 
    unit_price ASC;
-------------------------------------------

---------List all salespeople and the total sales they made.------------
select salesperson , sum(quantity*unit_price) as [total sales] from TestSchema.salesdata
group by salesperson

---------Show total sales amount for each category, sorted in descending order.----
select category, sum(quantity*unit_price) as [total sales] from TestSchema.salesdata 
group by category 
order by [total sales] desc

------Show the average unit price for each category.-------
select category,avg(unit_price) from TestSchema.salesdata
group by category

----------Find products sold more than 5 units in a single sale.------
SELECT 
    sale_id,
    product,
    quantity,
    unit_price,
    (quantity * unit_price) AS total_sales_amount
FROM 
    TestSchema.salesdata
WHERE 
    quantity > 5;


---Count how many sales happened in each region.----
select region,count(product) from TestSchema.salesdata
group by region

--------Show total sales amount per salesperson and region.------
select salesperson, region, sum(quantity*unit_price) as [total sales] from TestSchema.salesdata
group by salesperson, region

-------------------monthwise sales---------

select FORMAT(sale_date,'yyyy-MM') as mnthsale , sum(quantity*unit_price) as total_sales from TestSchema.salesdata
group by FORMAT(sale_date,'yyyy-MM')
order by mnthsale

------------------------------------

select * from TestSchema.salesdata
group by category
