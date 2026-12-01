--creating a new table using create command
--the table is being created in the Mydatabase db
create table persons (
	id int not null,
	person_name varchar(50) not null,
	birth_date date,
	phone varchar(15) not null,
	constraint pk_persons primary key(id)
)

--view table after creation
select * from persons

--add a new col using alter and add
Alter table persons
add email varchar(50) not null

--view after modification
select * from persons

/*cannot add a column in the middle of 
the table without deleting the whole table*/

--removing a col using alter and drop
alter table persons
drop column phone

--viewing after modification
select * from persons

--deleting the whole table using drop command
--caution before deleting
drop table persons