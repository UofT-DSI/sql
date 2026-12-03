/* MODULE 5 */
/* CROSS  JOIN */


/* 1. CROSS JOIN sizes with product*/

DROP TABLE IF EXISTS TEMP.sizes;
CREATE TEMP TABLE IF NOT EXISTS TEMP.sizes (size TEXT);

INSERT INTO TEMP.sizes
VALUES('small'),
('medium'),
('large');

DROP TABLE IF EXISTS TEMP.colours;
CREATE TEMP TABLE IF NOT EXISTS TEMP.colours (colour_id INT, colour TEXT);

INSERT INTO TEMP.colours
VALUES(1,'red'),
(2,'green'),
(3,'orange'),
(4,'purple');


SELECT * FROM TEMP.sizes;
SELECT * FROM TEMP.colours;

SELECT product_name, product_qty_type,size,colour

FROM product -- 23 ROWS
CROSS JOIN temp.sizes -- 3 ROWS
--3*23 = 69 rows for the cartesian product
CROSS JOIN temp.colours --4 ROWS -- add colour if you would like
--69*4 = 276 rows for the cartesian product

ORDER BY product_id, size desc, colour_id;


SELECT size, colour
from sizes
CROSS join colours



--------------------------------------------------------------------------------------------------------------------------------------------
