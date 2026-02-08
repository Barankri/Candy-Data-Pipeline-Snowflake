create or replace table Candy_Data_Project.GOLD.fact_sales as
select 
    s.order_id,
    s.order_date,
    s.customer_id as customer_key,
    s.product_id as product_key,
    s.postal_code as postal_key,
    s.quantity,
    s.unit_price,
    s.total_sales,
    p.product_cost,
    (s.quantity * p.product_cost) as total_cost,
    (s.total_sales - (s.quantity * p.product_cost)) as gross_profit,
    s.region
from candy_data_project.silver.sales s
left join candy_data_project.GOLD.dim_products p on s.product_id = p.product_key;

--  (The "Master" Join)
select 
    s.order_id,
    s.order_date, 
    c.customer_name,
    p.product_name,
    p.category,
    l.city,
    l.country,
    f.factory_key as factory_name,
    s.total_sales,
    s.gross_profit
from candy_data_project.gold.fact_sales s
join candy_data_project.gold.dim_customers c on s.customer_key = c.customer_key
join candy_data_project.gold.dim_products p on s.product_key = p.product_key
join candy_data_project.gold.dim_location l on s.postal_key = l.postal_key
join candy_data_project.gold.dim_factories f on p.factory_name = f.factory_key;