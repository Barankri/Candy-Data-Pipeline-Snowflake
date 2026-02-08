create or replace table candy_data_project.silver.Sales as
select
    "ORDER_ID" as order_id , 
    "ORDER_DATE"::date as order_date,
    "CUSTOMER_ID" as customer_id,
    "PRODUCT_ID" as product_id,
    "POSTAL_CODE"::varchar as postal_code,
    cast("UNITS" as int) as quantity,
    (cast("SALES" as float)/nullif(cast("UNITS" as int),0)) as unit_price,
    cast("SALES" as float) as total_sales,
    'USA' as region
from CANDY_DATA_PROJECT.BRONZE.SALES_USA
where "ORDER_ID" is not null
union all
select 
    "ORDER_ID",
    "ORDER_DATE"::date,
    "CUSTOMER_ID",
    "PRODUCT_ID",
    "POSTAL_CODE"::varchar,
    cast("UNITS" as int),
    cast("PRICE_PER_UNIT" as float),
    (cast("PRICE_PER_UNIT" as float)*cast("UNITS" as int)) as total_sales,
    'CANADA'
from CANDY_DATA_PROJECT.BRONZE.SALES_CANADA
where "ORDER_ID" is not null;