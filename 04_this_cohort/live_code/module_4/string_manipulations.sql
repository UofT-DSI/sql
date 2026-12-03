/* MODULE 4 */
/* String Manipulations */


/* 1. ltrim, rtrim, trim*/
SELECT
LTRIM('                        THOMAS ROSENTHAL                   ') as [ltrim]
,RTRIM('                     THOMAS ROSENTHAL              ') as [rtrim]
,TRIM('                     THOMAS ROSENTHAL           ') as both;

/* 2. replace*/
SELECT
customer_first_name
,REPLACE(customer_first_name, 'a','e') as cust_a_to_e
,REPLACE(customer_first_name,'a',customer_last_name) as chaos

FROM customer;

/* 3. upper, lower*/

/* 4. concat with || */
SELECT *
,customer_first_name || ' ' || customer_last_name as customer_name
,LOWER(customer_first_name) || ', ' || UPPER(customer_last_name) || ' ' || customer_postal_code as customer_details
,NULL || 'thomas'

FROM customer;

/* 5. substr */
SELECT customer_last_name
,substr(customer_last_name,4) as [4] -- any length from the 4th character
,substr(customer_last_name,4,2) as [4,2] -- length of 2 from the 4th character
,substr(customer_last_name, -5,4) as count_from_right -- counting from the right 5 characters in 4 characters out

FROM customer;

/* 6. length */
SELECT customer_last_name
,length(customer_last_name) as length

FROM customer;

/* 7. unicode, char */
SELECT unicode('b') as b;

SELECT 
'THOMAS

ROSENTHAL' as extra_linefeed_column

,replace('THOMAS

ROSENTHAL', char(10), ' ') as better_linebreak; -- removing all instances of line break from the string 


/* 8. REGEXP in a WHERE statement */
SELECT * FROM customer
WHERE customer_last_name REGEXP '(a)$'


--------------------------------------------------------------------------------------------------------------------------------------------
