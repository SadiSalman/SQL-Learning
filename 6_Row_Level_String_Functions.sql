USE MyDatabase
--customer firstname with country
SELECT first_name,
	country,
	CONCAT(first_name,'-',country) AS 'Name-Country'
FROM customers;

--firstname to UPPERcase
SELECT first_name,
	UPPER(first_name) AS 'UPNAME'
FROM customers;

--firstname to lowercase
SELECT first_name,
	LOWER(first_name) AS 'LOWNAME'
FROM customers;

--get all the names that contains whitespaces
--not a row level approach
SELECT first_name
FROM customers
WHERE first_name LIKE('% %')

--other way, row level, with trimmed name
SELECT first_name,
	LEN(FIRST_NAME)  NAME_LENGTH,
	TRIM(FIRST_NAME) TRIMMED_NAME,
	LEN(TRIM(FIRST_NAME)) LEN_TRIMMED
FROM customers
WHERE LEN(FIRST_NAME) != LEN(TRIM(FIRST_NAME));

--REMOVE DAHSES FROM A PHONE NO
SELECT
	'123-456-678' AS PHONE,
REPLACE('123-456-678', '-', '') CLEANED;

--CHANGE FILE TYPE
SELECT 
	'FILE.txt' AS 'previous_name',
	REPLACE('FILE.txt', '.txt', '.pdf') 'New_name';
	
--length of customer's first name
SELECT first_name,
	LEN(FIRST_NAME) AS Name_Length
FROM customers;

--LEFT n RIGHT
--Retrieve the first two characters of each first name
SELECT 
    first_name,
    LEFT(TRIM(first_name), 2) AS first_2_chars
FROM customers

--Retrieve the last two characters of each first name
SELECT 
    first_name,
    RIGHT(first_name, 2) AS last_2_chars
FROM customers

--SUBSTRING
--Retrieve a list of customers' first names after removing the first character
SELECT 
    first_name,
    SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS trimmed_name
FROM customers	

--Nesting
SELECT
first_name, 
UPPER(LOWER(first_name)) AS nesting
FROM customers