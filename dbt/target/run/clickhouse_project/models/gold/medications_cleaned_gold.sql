
  
    
    
    
        
        insert into `gold`.`medications_cleaned_gold`
        ("year", "month", "ingredient", "total_persons", "total_prescriptions", "total_packages", "total_amount", "total_hk_amount", "total_over_ref_price", "total_copay_no_trh", "total_copay_with_trh")-- Gold layer fact table for medications sales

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
  
  