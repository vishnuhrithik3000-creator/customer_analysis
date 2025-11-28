create database shopping;
SELECT * FROM shopping_data LIMIT 10; 
-- 1.what is total revenue by gender ?
select gender , sum(purchase_amount) as revenue
from shopping_data
group by gender;

-- 2. which customer used a dis but still spend more than avg purchase amount.?

select customer_id, purchase_amount 
from shopping_data
where discount_applied = 'yes' and purchase_amount >= (select avg(purchase_amount) from shopping_data);

-- 3. which are top 5 review product.?

select item_purchased , round(avg (review_rating ),2) as "avg rating"
from shopping_data
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- 4. compare the avg purchase amounts between standard and express shipping.? 
select shipping_type,
round(avg(purchase_amount),2) as "avg"
from shopping_data
where shipping_type in('Standard','Express')
group by shipping_type;
-- 5. do subcribers spend more money or non-sub.?
select subscription_status,
count(customer_id) as total_customers,
round(avg(purchase_amount),2) as avg_spend,
sum(purchase_amount) as total_revenue
from shopping_data
group by subscription_status
order by total_revenue,avg_spend;
SELECT * FROM shopping_data LIMIT 10; 

-- 6. which top 5 product are dico applied seller.? in %

select item_purchased,
100*sum(case when discount_applied = 'yes' then 1 else 0 end)/count(*) as discount_rate
from shopping_data
group by item_purchased
order by discount_rate desc
limit 5;

-- 7.segment of customers, wether they are loyel, new.?



SELECT * FROM shopping_data LIMIT 10; 


