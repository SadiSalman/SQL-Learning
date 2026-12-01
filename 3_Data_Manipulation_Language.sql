--data insertion using insert into
--optional colnames if cols are note specified
--match the #of cols and values
--multiple values can be inserted at once
insert into customers (id, first_name,country, score)
values
	(6, 'Bosco', 'Italy' , NULL),
	(7, 'Rafi', NULL, 100)


--match the order of values with the cols
--caution while inserting you may insert wrong data in wrong col

--viewing data after insertion
select * from customers

--inserting only necessary columns
insert into customers (id, first_name)
values
	(8, 'Bodi')

--practice inserts
insert into customers (id, first_name,country, score)
values
	(9, 'Li', 'China' , 450),
	(10, 'Peter', 'Russia', 150)

--viewing data after insertion
select * from customers

--inserting using a source table
--from customers into new table persons
--viewing the source first
select * from customers

--create the table first
CREATE TABLE persons (
    id INT,
    person_name VARCHAR(100),
    birth_date DATE,
    phone VARCHAR(20)
)

--view the table first to understand the structure
select * from persons

--adding the contraint
alter table persons
add constraint pk_persons Primary key(id)

--readying the data using query
select 
id,
first_name,
Null,
'Unknown' 
from customers

--working. now using this data inside a insert command
Insert into persons (id, person_name, birth_date, phone)
select 
id,
first_name,
Null,
'Unknown'
from customers

--viewing after creation
select * from persons

--updating the data using Update SET and Where clause
--viewing the current table data
select * from customers

--checking the correct row before updating
select * from customers
where id = 6

--now update
Update customers
set score = 0
where id = 6

--review changes
select * from customers
where id = 6

--another task
select * from customers
where id = 10

--updating
Update customers
set score = 0,
	country = 'UK'
where id = 10

--review
select * from customers
where id = 10

--another task
select * from customers
where score is Null

--update now
update customers
set score = 0
where score is null

--review
select * from customers
where score is Null

--deleting rows using delete
Delete from customers 
Where id > 5

--review
select * from customers

--deletion of a whole table
delete * from persons

--review
select * from persons

--use truncate
truncate table persons

--reviewing
select * from persons