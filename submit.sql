--psql -f init.sql -- this will creat and seed the database
--psql -d mainframe_override --this will connect to mainframe override

--\dt to see the tables 

-- got the user name of the perdon using select * from forum_post where date>= 2048-04-01 AND date < DATE '2048-05-01';
-- whick it gave me nbZY_ | smart-money-44 | 2048-04-08 00:00:00 | Get rich fast | 
--You should all invest in EmptyStack Solutions soon or you'll regret it. 
--My dad works there and he's got some serious inside intel. 
--Their self-driving taxis are the future and the future is here.
--(1 row)

--step two was to get the last name of the user 
-- i did SELECT username, first_name, last_name FROM forum_accounts Where username = 'smart-money-44';
-- which gave me  username    | first_name | last_name 
----------------+------------+-----------
-- smart-money-44 | Brad       | Steele
--(1 row)


--STEP 3-- Find all other accounts with the same last name.
-- what i did was select username, first_name, last_name from forum_accounts where last_name = 'Steele';
-- which gave me
----- username     | first_name | last_name 
-------------------+------------+-----------
---sharp-engine-57 | Andrew     | Steele
---stinky-tofu-98  | Kevin      | Steele
---smart-money-44  | Brad       | Steele

--step 4 Find all accounts in `emptystack_accounts` with the same last name.
-- what i did was --select username, first_name, last_name from emptystack_accounts where last_name = 'Steele';
--gave me
-----username    | first_name | last_name 
-----------------+------------+-----------
--triple-cart-38 | Andrew     | Steele
--lance-main-11  | Lance      | Steele

--step 5 --STEP 5-- There will only be one EmptyStack employee with a forum account. Use their credentials
-- SELECT username, password FROM emptystack_accounts WHERE first_name = 'Andrew' and last_name = 'Steele';
--    username    |  password   
----------------+-------------
-- triple-cart-38 | password456
--(1 row)

--STEP 6-- Find the message in `emptystack_messages` that mentions a project involving
   --self-driving taxis. That message is sent from an admin account and also reveals
   --the project code.
--\d emptystack_messages
--select id, "from" ,subject, body from emptystack_messages where body ilike '%taxi%' or body
--ilike '%self-driving%' or body ilike '%self driving%';
--results below:

-- id   |     from     |   subject    |                            body                            
--------+--------------+--------------+------------------------------------------------------------
--LidWj | your-boss-99 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.


--STEP 7-- Get the credentials for the admin account from `emptystack_accounts`.
-- select username, password, first_name, last_name from emptystack_accounts where username='your-boss-99';

--results
------username   |    password    | first_name | last_name 
---------------+----------------+------------+-----------
--your-boss-99 | notagaincarter | Skylar     | Singer


--step 8  Get the ID of the project from `emptystack_projects`
--select id, code from emptystack_projects where code ilike '%taxi%';
------- id    | code 
------------+------
-- DczE0v2b | TAXI

--STEP 9-- Use that information to stop the project: `node mainframe -stop`!
--final results 
--\q
--Username: your-boss-99
--Password: notagaincarter
--Welcome, your-boss-99.
--Project ID: DczE0v2b
--Initiating project shutdown sequence...
--5...
--4...
--3...
--2...
--1...
--Project shutdown complete.