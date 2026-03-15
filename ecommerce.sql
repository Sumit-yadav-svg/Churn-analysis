create database mydatabase;
select * from ecommerce_customer_churn_dataset;

use mydatabase;
show databases;
select * from ecommerce;
desc ecommerce;
select count(*) from ecommerce where churned=1 ;
# 1 What percentage of customers have churned (Churned = 1)?
select
round(sum(case when churned=1 then 1 else 0 end )/count(*)*100,2) as total_churned_rate from ecommerce;
# 2 What is the total number of customers in the dataset?
select count(*) as Number_of_customer  from ecommerce;
# 3 What is the average Lifetime_Value of customers?
select round(avg(lifetime_value),2) avg_life_time_vlaue from ecommerce;
# 4  What is the average Membership_Years of customers?
select round(avg(Membership_Years),2) as avg_Membership_Years from ecommerce;
# 5 Which Gender generates more total purchases?
select Gender,round((Total_purchases),2) as Total_purchases from ecommerce group by Gender;
# 6 Which City has the highest number of customers?
select city,count(*) as number_of_customer from ecommerce group by city order by number_of_customer desc;
# 7 Which Country has the highest churn rate?
select country,round(sum( case when churned=1 then 1 else 0 end)*100/count(*),2)  as Churn_rate from ecommerce group by country order by Churn_rate desc;
# 8 What is the total revenue generated
select round(sum(Total_purchases*Average_order_value),2) as Total_Revenue from ecommerce;
# 9 Which Country generates the highest revenue?
select country,round(sum(Total_purchases*Average_order_value),2) as Total_Revenue from ecommerce group by country order by Total_revenue desc;
# 10 What is the churn rate by Gender?
select Gender,round(sum( case when churned=1 then 1 else 0 end)*100/count(*),2)  as Churn_rate from ecommerce group by Gender order by Churn_rate desc;
# 11 Do customers with high Cart_Abandonment_Rate churn more?
SELECT 
CASE 
    WHEN Cart_Abandonment_Rate < 0.3 THEN 'Low'
    WHEN Cart_Abandonment_Rate BETWEEN 0.3 AND 0.6 THEN 'Medium'
    ELSE 'High'
END AS Cart_Abandonment_Level,

COUNT(*) AS Total_Customers,
ROUND(AVG(Churned)*100,2) AS Churn_Rate
FROM ecommerce
GROUP BY Cart_Abandonment_Level
ORDER BY Churn_Rate DESC;
select distinct days_since_last_purchase from ecommerce order by days_since_last_purchase asc;
# 12 Are customers with high Days_Since_Last_Purchase more likely to churn
select
case when days_since_last_purchase < 29 then "low"
when days_since_last_purchase  between 29 and 70 then "medium"
else "higher" end as group_purchase,
count(*) as Total_customer,avg(churned)*100 as churned_rate from ecommerce group by group_purchase order by churned_rate desc; 
# 13 Do customers with higher Membership_Years spend more?
select avg(Membership_Years) from ecommerce;
select
case when Membership_Years < 3 then "low"
when Membership_Years between 3 and 6 then "medium"
else "high" end as membership_year_grp
 ,round(sum(Total_Purchases),2) as Total_purchase from ecommerce group by membership_year_grp order by Total_purchases asc;
