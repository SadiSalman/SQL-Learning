--View the table first
SELECT * FROM CUSTOMERS

--From USA and Score greater than 500
SELECT * FROM customers
WHERE country = 'USA'
	AND score > 500;

--From USA or Score greater than 500
SELECT * FROM customers
WHERE country = 'USA'
	OR score > 500;

--Score not less than 500
SELECT * FROM customers
WHERE NOT score < 500;

--Another way
SELECT * FROM customers
WHERE score >= 500;

--Score between 100 and 500
SELECT * FROM customers
WHERE score BETWEEN 100 AND 500;

--another way
SELECT * FROM customers
WHERE score >=100 AND score <= 500;

--customers from Germany or USA
SELECT * FROM customers
WHERE country IN ('USA','Germany');

--another way
SELECT * FROM customers
WHERE country = 'USA' OR country = 'Germany';

--first_name starts with an M
SELECT * FROM customers
WHERE first_name LIKE 'M%';

--first_name ends with an n
SELECT * FROM customers
WHERE first_name LIKE '%n';

--first_name contains an r
SELECT * FROM customers
WHERE first_name LIKE '%r%';

--first_name has an r in 3rd position char
SELECT * FROM customers
WHERE first_name LIKE '__r%';