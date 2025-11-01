-- Gold layer fact table for medications sales
{{ config(
    alias='medications_cleaned_gold',
    materialized='table'
) }}
SELECT
    year,
    month,
    ingredient,
    SUM(persons) AS total_persons,
    SUM(prescriptions) AS total_prescriptions,
    SUM(packages_count) AS total_packages,
    SUM(total_amount) AS total_amount,
    SUM(hk_amount) AS total_hk_amount,
    SUM(over_ref_price) AS total_over_ref_price,
    SUM(copay_no_trh) AS total_copay_no_trh,
    SUM(copay_with_trh) AS total_copay_with_trh
FROM silver.medications_monthly
GROUP BY year, month, ingredient
