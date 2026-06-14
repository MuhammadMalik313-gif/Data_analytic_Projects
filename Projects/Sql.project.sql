-- create table bank_file(
-- customer_id int primary key,
-- 	credit_score int ,
-- 	country VARCHAR(50),
-- 	gendar varchar(10),
-- 	age int,
-- 	tenure int,
-- 	balance float,
-- 	products_number int,
-- 	credit_card boolean,
-- 	active_number int,
-- 	estimated_salary  float,
-- 	churn boolean
	
-- )
select * from bank_file

select count (*) as total_customers from bank_file

select count (*) as churned_customers from bank_file
where churn;

SELECT COUNT(*) AS active_customers #Total Active Customers
FROM  bank_file
WHERE churn = FALSE;

SELECT country,
       COUNT(*) AS churned_customers      #Country-wise Churn
FROM  bank_file
WHERE churn = TRUE         
GROUP BY country
ORDER BY churned_customers DESC;


SELECT AVG(balance) AS avg_balance_churned   --Average Balance of Churned Customers
FROM bank_file
WHERE churn = TRUE;

SELECT gendar,
       COUNT(*) AS churned_customers    --  Gender-wise Churn
FROM bank_file
WHERE churn = TRUE
GROUP BY gendar;


SELECT 
    AVG(CASE WHEN churn THEN 1 ELSE 0 END) * 100   #Churn rate of the bank is 20.37%, meaning approximately 1 in 5 customers are leaving the service.”
    AS churn_rate_percentage
FROM bank_file;





SELECT TRIM(LOWER(gendar)), COUNT(*) 
FROM bank_file
GROUP BY TRIM(LOWER(gendar));