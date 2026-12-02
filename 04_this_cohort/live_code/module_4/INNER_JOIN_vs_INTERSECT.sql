/* MODULE 4 */
/*DIFFERENCES BETWEEN INNER JOIN AND INTERSECT  */


SELECT DISTINCT -- same if DISTINCT is applied, but will duplicate w/o distinct
 p.product_id as p_prod
,cp.product_id as cp_prod
,vendor_id -- can select non-matching columns

FROM product p
INNER JOIN customer_purchases as cp
	on p.product_id = cp.product_id; -- will never result in NULL
	
	
SELECT product_id FROM product
INTERSECT
SELECT product_id FROM customer_purchases; -- could result in NULL

--------------------------------------------------------------------------------------------------------------------------------------------