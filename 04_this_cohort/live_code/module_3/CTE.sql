/* MODULE 3 */
/* Common Table Expression (CTE) */


/* 1. Calculate sales per vendor per day */
;WITH vendor_daily_sales AS (
SELECT 
md.market_date
,market_day
,market_week
,market_year
,vendor_name
,SUM(quantity*cost_per_quantity) as sales

FROM customer_purchases as cp
INNER JOIN market_date_info as md
	on cp.market_date = md.market_date
INNER JOIN vendor as v
	on v.vendor_id = cp.vendor_id
	
GROUP BY md.market_date, v.vendor_id
)

-- add some other CTE
, name_of_the_other_CTE AS
(
SELECT * FROM product
)


/* ... re-aggregate the daily sales for each WEEK instead now  */
SELECT
market_year
,market_week
,vendor_name
,SUM(sales)

FROM vendor_daily_sales

GROUP BY market_year
, market_week
, vendor_name
--------------------------------------------------------------------------------------------------------------------------------------------
