-- models/silver/medications_cleaned.sql

with bronze_data as (
    select *
    from bronze.medications_sold
)
select
    year,
    month,
    month_date,
    ingredient,
    package,
    persons,
    prescriptions,
    packages_count,
    total_amount,
    hk_amount,
    over_ref_price,
    copay_no_trh,
    copay_with_trh
from bronze_data
where year is not null
  and month is not null
