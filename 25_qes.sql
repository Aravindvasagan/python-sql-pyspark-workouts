--Recursive CTE 
CREATE OR REPLACE TABLE employee (emp_id INT,  emp_name STRING, manager_id INT);
INSERT INTO employee VALUES
	(1, 'CEO', NULL),
	(2, 'Manager1', 1),
	(3, 'Manager2', 1),
	(4, 'Engineer1', 2),
	(5, 'Engineer2', 2),
	(6, 'Analyst', 	3);


CREATE OR REPLACE TABLE products ( product_id INT, product_name STRING, category_id INT );
INSERT INTO products VALUES (101,'Laptop',1), (102,'Mobile',1), (103,'SQL Book',2), (104,'T-Shirt',3);

CREATE OR REPLACE TABLE orders ( order_id INT, customer_id INT, product_id INT, amount DECIMAL(10,2), order_date DATE ); 
INSERT INTO orders VALUES (1001,1,101,50000,'2024-01-15'), (1002,1,102,20000,'2024-02-10'), (1003,2,103,1000,'2024-02-15'), (1004,2,104,1500,'2024-03-01'), (1005,3,101,60000,'2024-03-15'), (1006,3,102,25000,'2024-04-01'), (1007,4,104,3000,'2024-04-10');

CREATE OR REPLACE TABLE categories ( category_id INT, category_name STRING ); 
INSERT INTO categories VALUES (1,'Electronics'), (2,'Books'), (3,'Clothing');

CREATE OR REPLACE TABLE customers ( customer_id INT, customer_name STRING, email STRING ); 
INSERT INTO customers VALUES (1,'Aravind','aravind@gmail.com'), (2,'John','john@gmail.com'), (3,'David','david@gmail.com'), (4,'Sara','sara@gmail.com'), (5,'Mike','mike@gmail.com');

CREATE OR REPLACE TABLE employees ( employee_id INT, employee_name STRING, manager_id INT, salary INT ); 
INSERT INTO employees VALUES (1,'CEO',NULL,200000), (2,'John',1,120000), (3,'David',1,110000), (4,'Mike',2,130000), (5,'Sara',2,100000);
CREATE OR REPLACE TABLE logins( user_id INT, login_date DATE ); 
INSERT INTO logins VALUES (1,'2024-01-01'), (1,'2024-01-02'), (1,'2024-01-03'), (1,'2024-01-05'), (1,'2024-01-06'), (2,'2024-01-10'), (2,'2024-01-11'), (2,'2024-01-15');
CREATE OR REPLACE TABLE sales( product_id INT, sale_date DATE, amount DECIMAL(10,2) ); 
INSERT INTO sales VALUES (101,'2024-01-10',1000), (101,'2024-01-15',2000), (101,'2024-02-10',3000), (101,'2024-03-05',4000), (102,'2024-01-05',500), (102,'2024-02-10',1000), (102,'2024-03-10',1500);


#customers.show()
customers = spark.table("customers")
orders = spark.table("orders")
products = spark.table("products")
categories = spark.table("categories")
employees = spark.table("employees")
logins = spark.table("logins")
sales = spark.table("sales")
employees2 = spark.table("employees2")
orders2 = spark.table("orders2")
purchases = spark.table("purchases")

CREATE OR REPLACE TABLE employees ( employee_id INT, employee_name STRING, manager_id INT, salary INT ); 
INSERT INTO employees VALUES (1,'CEO',NULL,200000), (2,'John',1,120000), (3,'David',1,110000), (4,'Mike',2,130000), (5,'Sara',2,100000);

CREATE OR REPLACE TABLE employees2 ( employee_id INT, employee_name STRING, department_id INT, department_name STRING, salary INT ); 
INSERT INTO employees2 VALUES (1,'John',10,'IT',90000), (2,'David',10,'IT',85000), (3,'Mike',10,'IT',80000), (4,'Sara',10,'IT',75000), (5,'Tom',10,'IT',70000), (6,'Alex',10,'IT',95000), (7,'Mary',20,'HR',60000), (8,'Sam',20,'HR',65000), (9,'Chris',30,'Finance',90000), (10,'Bob',30,'Finance',85000), (11,'Nancy',30,'Finance',88000);

CREATE OR REPLACE TABLE orders2 ( order_id INT, customer_id INT, amount DECIMAL(10,2), order_date DATE ); INSERT INTO orders2 VALUES (1,101,500,'2023-01-10'), (2,101,800,'2024-01-15'), (3,102,1000,'2023-03-10'), (4,102,900,'2024-04-20'), (5,103,300,'2023-05-01'), (6,103,1200,'2024-06-10'), (7,104,1500,'2023-07-01'), (8,104,1800,'2024-08-01');

CREATE OR REPLACE TABLE purchases( user_id INT, purchase_date DATE );
INSERT INTO purchases VALUES (101,'2024-01-01'), (101,'2024-01-02'), (101,'2024-01-05'), (102,'2024-01-10'), (102,'2024-01-15'), (103,'2024-02-01'), (103,'2024-02-02'), (104,'2024-03-01');




