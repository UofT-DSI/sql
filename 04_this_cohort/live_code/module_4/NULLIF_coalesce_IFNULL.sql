/* MODULE 4 */
/* NULL Management */


/* 1. IFNULL: Missing product_size, missing product_qty_type */
SELECT *
,IFNULL(product_size, 'Unknown') as new_product_size
,IFNULL(product_size,product_qty_type) as silly_replacement

FROM product ;


/* 2. Coalesce */
SELECT *
,coalesce(product_size,product_qty_type,'missing') as more_replacements -- if the first value is null, then replace with the 2nd value, if that's null then "missing"
,coalesce(product_qty_type,product_size,'missing') as even_more_replacements
,IFNULL(IFNULL(product_qty_type,product_size),'missing') as same_as_column_above
FROM product;


/* 3. NULLIF
finding values in the product_size column that are "blank" strings and setting them to NULL if they are blank */
SELECT *
,IFNULL(product_size,'unknown') as not_both_null
,NULLIF(product_size, '') as both_null -- two single quotes
,coalesce(NULLIF(product_size,''),'unknown') as replaced_both

FROM product;


/* 4. NULLIF 
filtering which rows are null or blank */
SELECT *
,NULLIF(product_size,'') -- criteria we are filtering on

FROM product
WHERE NULLIF(product_size, '') IS NULL -- how many blanks OR nulls are there, in the same where statement



--------------------------------------------------------------------------------------------------------------------------------------------
