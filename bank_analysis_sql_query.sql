create database bank_analysis;
show tables;
select *from bank_churn;
select count(*)as total_cust
from bank_churn;

-- Question 1. What is the total number of customers, how many customers have left the bank, 
-- and how many are retained?
select count(*)as total_num_cust,
sum(exited)as left_cust,
count(*)-sum(exited) as retained_cust
from bank_churn;

-- Question 2. What is the overall customer churn rate of the bank?
select round(sum(exited)*100.0/count(*),2)as churn_percentage
from bank_churn;

-- Question 3. Which country has the highest customer churn rate?
select geography,
count(*)as total_cust,
sum(exited)as churned_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by geography
order by churn_rate desc;

-- Question 4. Which gender has a higher customer churn rate?
select gender,count(*)as total_cust,
sum(exited)as churned_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by gender
order by churn_rate desc;

-- Question 5. Which age group has the highest customer churn rate?
select 
case 
when age<30 then 'below 30'
when age<40 then '30-39'
when age<50 then '40-49'
when age<60 then '50-59'
else '60 above'
end as age_group,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by age_group
order by churn_rate desc;

-- Question 6. Are inactive customers more likely to leave the bank compared to active customers?
select 
case
when isactivemember=1 then 'active'
else 'inactive'
end as cust_status,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by cust_status
order by churn_rate desc;

-- Question 7. Does the number of bank products owned by a customer affect customer churn?
select numofproducts,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by numofproducts
order by churn_rate desc;

-- Question 8. Do customers with credit cards have a different churn rate compared to 
-- customers without credit cards?
select 
case 
when hascrcard=1 then 'has credit card'
else 'no credit card'
end as credit_card_status,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by credit_card_status
order by churn_rate desc;

-- Question 9. How does customer tenure affect the churn rate?
select tenure as years_with_bank,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by tenure
order by tenure;

-- Question 10. Which account balance group has the highest customer churn rate?
select 
case
when balance=0 then 'zero balance'
when balance<=50000 then 'low balance'
when balance<=100000 then 'medium balance'
else 'high balance'
end as balance_group,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by balance_group
order by churn_rate desc;

--  Question 11. Find the top 10 customers with the highest account balance who have left the bank.
select customerid,
surname,age,
geography,gender,
balance,estimatedsalary
from bank_churn
where exited=1
order by balance desc
limit 10;

-- Question 12. Rank countries based on customer churn rate using a window function.
with country_churn as(
select geography,
count(*)as total_cust,
sum(exited)as churn_cust,
round(avg(exited)*100,2)as churn_rate
from bank_churn
group by geography)

select geography,
total_cust,churn_cust,churn_rate,
rank() over(
order by churn_rate desc
)as churn_rank
from country_churn;

-- Question 13. Find customers who have left the bank and have not been active members.

select * from bank_churn
where exited=1 and isactivemember=0
order by balance desc;

use bank_analysis;