/* ASSIGNMENT 2 */
--Please write responses between the QUERY # and END QUERY blocks
/* SECTION 2 */

-- COALESCE
/* 1. Our favourite manager wants a detailed long list of products, but is afraid of tables! 
We tell them, no problem! We can produce a list with all of the appropriate details. 

Using the following syntax you create our super cool and not at all needy manager a list:

SELECT 
product_name || ', ' || product_size|| ' (' || product_qty_type || ')'
FROM product


But wait! The product table has some bad data (a few NULL values). 
Find the NULLs and then using COALESCE, replace the NULL with a blank for the first column with
nulls, and 'unit' for the second column with nulls. 

**HINT**: keep the syntax the same, but edited the correct components with the string. 
The `||` values concatenate the columns into strings. 
Edit the appropriate columns -- you're making two edits -- and the NULL rows will be fixed. 
All the other rows will remain the same. */
--QUERY 1
SELECT 
product_name || ', ' || coalesce(product_size, '') || ' (' || coalesce(product_qty_type, 'unit') || ')'
FROM product
--END QUERY



--Windowed Functions
/* 1. Write a query that selects from the customer_purchases table and numbers each customer’s  
visits to the farmer’s market (labeling each market date with a different number). 
Each customer’s first visit is labeled 1, second visit is labeled 2, etc. 

You can either display all rows in the customer_purchases table, with the counter changing on
each new market date for each customer, or select only the unique market dates per customer 
(without purchase details) and number those visits. 
HINT: One of these approaches uses ROW_NUMBER() and one uses DENSE_RANK(). 
Filter the visits to dates before April 29, 2022. */
--QUERY 2
--below is for the first approach, with the counter changing on each new market date for each customer
SELECT 
customer_id
,market_date
,DENSE_RANK() OVER(PARTITION BY customer_id ORDER by market_date ASC) as customer_visit
FROM customer_purchases
WHERE market_date < '2022-04-29'
ORDER by customer_id, market_date; 


--below is for the second approach of selecting only the unique market dates per customer
SELECT * 
,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY market_date ASC) as customer_visit
FROM
	(
	 SELECT DISTINCT 
	 customer_id
	 ,market_date
	 FROM customer_purchases
	 WHERE market_date < '2022-04-29'
	 ORDER by customer_id, market_date
	)
--END QUERY


/* 2. Reverse the numbering of the query so each customer’s most recent visit is labeled 1, 
then write another query that uses this one as a subquery (or temp table) and filters the results to 
only the customer’s most recent visit.
HINT: Do not use the previous visit dates filter. */
--QUERY 3
SELECT *
FROM 
	(
	 SELECT DISTINCT
	 customer_id
	 ,market_date
	 ,DENSE_RANK() OVER(PARTITION BY customer_id ORDER by market_date DESC) as customer_visit
	 FROM customer_purchases
	 ORDER by customer_id, customer_visit 
	)
WHERE customer_visit=1; 
--END QUERY


/* 3. Using a COUNT() window function, include a value along with each row of the 
customer_purchases table that indicates how many different times that customer has purchased that product_id. 

You can make this a running count by including an ORDER BY in the window function if desired.
Filter the visits to dates before April 29, 2022. */
--QUERY 4
SELECT 
customer_id
,product_id
,market_date
,COUNT() OVER(PARTITION by customer_id, product_id) as count_product
FROM customer_purchases
WHERE market_date < '2022-04-29'
ORDER by customer_id, product_id; 
--END QUERY


-- String manipulations
/* 1. Some product names in the product table have descriptions like "Jar" or "Organic". 
These are separated from the product name with a hyphen. 
Create a column using SUBSTR (and a couple of other commands) that captures these, but is otherwise NULL. 
Remove any trailing or leading whitespaces. Don't just use a case statement for each product! 

| product_name               | description |
|----------------------------|-------------|
| Habanero Peppers - Organic | Organic     |

Hint: you might need to use INSTR(product_name,'-') to find the hyphens. INSTR will help split the column. */
--QUERY 5
SELECT
product_id
,product_name
,iif(instr(product_name, '-')!=0, ltrim(rtrim(substr(product_name, instr(product_name, '-')+1))), 'NULL') as description
FROM product
--END QUERY


/* 2. Filter the query to show any product_size value that contain a number with REGEXP. */
--QUERY 6
SELECT
product_id
,product_size
FROM product
WHERE product_size REGEXP '[0-9]';
-- the line below also works
--WHERE product_size REGEXP '\d';
--END QUERY


-- UNION
/* 1. Using a UNION, write a query that displays the market dates with the highest and lowest total sales.

HINT: There are a possibly a few ways to do this query, but if you're struggling, try the following: 
1) Create a CTE/Temp Table to find sales values grouped dates; 
2) Create another CTE/Temp table with a rank windowed function on the previous query to create 
"best day" and "worst day"; 
3) Query the second temp table twice, once for the best day, once for the worst day, 
with a UNION binding them. */
--QUERY 7 
SELECT 
market_date
,total_sale
FROM
(
	SELECT 
	*
	,ROW_NUMBER() OVER(ORDER BY total_sale DESC) as totalsale_max
	FROM
	(
 	 SELECT 
   	 market_date
	 ,SUM(quantity*cost_per_quantity) as total_sale
	 FROM customer_purchases
	 GROUP BY market_date
	)
)
WHERE totalsale_max=1

UNION

SELECT 
market_date
,total_sale
FROM
(
	SELECT 
	*
	,ROW_NUMBER() OVER(ORDER BY total_sale) as totalsale_min
	FROM
	(
	 SELECT 
	 market_date
	 ,SUM(quantity*cost_per_quantity) as total_sale
	 FROM customer_purchases
	 GROUP BY market_date
	)
)
WHERE totalsale_min=1
--END QUERY



/* SECTION 3 */

-- Cross Join
/*1. Suppose every vendor in the `vendor_inventory` table had 5 of each of their products to sell to **every** 
customer on record. How much money would each vendor make per product? 
Show this by vendor_name and product name, rather than using the IDs.

HINT: Be sure you select only relevant columns and rows. 
Remember, CROSS JOIN will explode your table rows, so CROSS JOIN should likely be a subquery. 
Think a bit about the row counts: how many distinct vendors, product names are there (x)?
How many customers are there (y). 
Before your final group by you should have the product of those two queries (x*y).  */
--QUERY 8
SELECT
vendor_name
,product_id
,sum(total_price) as money_made
FROM (
	SELECT DISTINCT
	vendor_name
	,product_id
	,original_price*5 as total_price
	,customer_id
	FROM vendor_inventory as vi
	INNER JOIN vendor as v
		ON vi.vendor_id = v.vendor_id
	CROSS JOIN (
		SELECT DISTINCT
		customer_id
		FROM customer 
	) as c
)
GROUP by vendor_name, product_id
--END QUERY


-- INSERT
/*1.  Create a new table "product_units". 
This table will contain only products where the `product_qty_type = 'unit'`. 
It should use all of the columns from the product table, as well as a new column for the `CURRENT_TIMESTAMP`.  
Name the timestamp column `snapshot_timestamp`. */
--QUERY 9
DROP TABLE if EXISTS temp.product_units;
CREATE temp TABLE product_units as
	SELECT *
	,CURRENT_TIMESTAMP as snapshot_timestamp
	FROM product
	WHERE product_qty_type = 'unit';
--END QUERY


/*2. Using `INSERT`, add a new row to the product_units table (with an updated timestamp). 
This can be any product you desire (e.g. add another record for Apple Pie). */
--QUERY 10
INSERT INTO temp.product_units
VALUES('100', 'Apple Pie', "10''", '3', 'unit', CURRENT_TIMESTAMP); 
--END QUERY


-- DELETE
/* 1. Delete the older record for whatever product you added. 

HINT: If you don't specify a WHERE clause, you are going to have a bad time.*/
--QUERY 11
DELETE FROM temp.product_units
WHERE snapshot_timestamp = (
	SELECT max(snapshot_timestamp)
	FROM temp.product_units
); 
--END QUERY


-- UPDATE
/* 1.We want to add the current_quantity to the product_units table. 
First, add a new column, current_quantity to the table using the following syntax.

ALTER TABLE product_units
ADD current_quantity INT;

Then, using UPDATE, change the current_quantity equal to the last quantity value from the vendor_inventory details.

HINT: This one is pretty hard. 
First, determine how to get the "last" quantity per product. 
Second, coalesce null values to 0 (if you don't have null values, figure out how to rearrange your query so you do.) 
Third, SET current_quantity = (...your select statement...), remembering that WHERE can only accommodate one column. 
Finally, make sure you have a WHERE statement to update the right row, 
	you'll need to use product_units.product_id to refer to the correct row within the product_units table. 
When you have all of these components, you can run the update statement. */
--QUERY 12

-- below is to create a temp table with the "last" quantity per product
DROP TABLE IF EXISTS temp.vi_last;
CREATE TABLE temp.vi_last as
SELECT
product_id
,market_date
,quantity
FROM vendor_inventory 
WHERE market_date = (
	SELECT max(market_date)
	FROM vendor_inventory
	GROUP by product_id
)

-- add current_quantity column to product_units
ALTER TABLE temp.product_units
ADD current_quantity INT

-- left join with product_units as the "centre", and coalesce NULL to 0
DROP TABLE IF EXISTS temp.product_units_final;
CREATE TABLE temp.product_units_final as
SELECT 
pu.product_id
,product_name
,product_size
,product_category_id
,product_qty_type
,snapshot_timestamp
,current_quantity
,coalesce(quantity, '0') as new_quantity
FROM temp.product_units as pu
LEFT JOIN temp.vi_last as vl
	ON pu.product_id = vl.product_id

-- update current_quantity if new_quantity is NOT equal to 0
UPDATE temp.product_units_final
SET current_quantity = new_quantity
WHERE new_quantity != '0'

-- drop new_quantity from the table, "temp.product_units_final" is the final required table
ALTER TABLE temp.product_units_final
DROP COLUMN new_quantity;
--END QUERY



