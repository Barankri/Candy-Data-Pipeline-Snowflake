create table Candy_Data_Project.GOLD.dim_customers as 
select
    CUSTOMER_ID as customer_key,
    CUSTOMER_NAME as customer_name,
    ADDRESS as address,
    AGE as age
from candy_data_project.bronze.customers;

-- Dim Factories
create table Candy_Data_Project.GOLD.dim_factories as
select
    FACTORY as factory_key,
    LATITUDE as lat,
    LONGITUDE as lon
from candy_data_project.bronze.factories;

-- Dim Products (Joined with Targets)
create or replace table Candy_Data_Project.GOLD.dim_products as
select
    p.PRODUCT_ID as product_key,
    p.PRODUCT_NAME as product_name,
    p.DIVISION as category,
    p.FACTORY as factory_name,
    p.UNIT_PRICE as product_price,
    p.UNIT_COST as product_cost,
    t.TARGET as category_target
from candy_data_project.bronze.products p
left join candy_data_project.bronze.targets t on p.DIVISION = t.DIVISION;

-- Dim Location
create table Candy_Data_Project.GOLD.dim_location as
select postal_key, city, state_province, country, region_country
from (
    select POSTAL_CODEvarchar as postal_key, CITY as city, StateProvince as state_province, CountryRegion as country, REGION as region_country 
    from candy_data_project.bronze.sales_usa
    union
    select POSTAL_CODEvarchar, CITY, StateProvince, CountryRegion, REGION
    from candy_data_project.bronze.sales_canada
) where postal_key is not null;