
    
use classicmodels;
select * from zepto_v2;

-- count of rows
select count(*) from zepto_v2;

-- sample data
select * from zepto_v2
limit 10;

-- null values;
select * from zepto_v2
where name is null
or 
Category is null
or 
mrp  is null
or 
discountPercent is null
or 
discountedSellingPrice is null
or 
weightInGms is null
or 
outOfStock is null
or 
quantity is null
or 
availableQuantity is null


select * from zepto_v2
where name is null
or 
Category is null
or 
mrp  is null
or 
discountPercent is null
or 
discountedSellingPrice is null
or 
weightInGms is null
or 
outOfStock is null
or 
quantity is null
or 
availableQuantity is null

select * from zepto_v2
where name is null
or 
Category is null
or 
mrp  is null
or 
discountPercent is null
or 
discountedSellingPrice is null
or 
weightInGms is null
or 
outOfStock is null
or 
quantity is null
or 
availableQuantity is null

-- different product categories



select distinct category
from zepto_v2
order by Category;

select distinct category
from zepto_v2
order by Category;



-- products i stock vs out of stock
select outOfStock, count(name)
from zepto_v2
group by outOfStock;

-- product name present multiple times
select name, count(category)as "number of category"
from zepto_v2
group by name
having count(Category)>1
order by count(Category) desc;

-- data cleaning

-- product with price = 0
select  * from zepto_v2
where mrp = 0 or discountedSellingPrice = 0;

delete from zepto_v2
where mrp =0; 

-- convert paisa to rupies

update zepto_v2
set mrp = mrp/100,
discountedSellingPrice = discountedSellingPrice/100;

update zepto_v2
set mrp = mrp/100,
discountedSellingPrice = discountedSellingPrice/100;

select mrp, disccountedSellingPrice from zepto_v2

-- find the top 10 best values product based on the discount percentage
select distinct,name,mrp,discountPercent
from Zepto
order by discountPercent desc
limit 10;

select distinct,name,mrp,discountPercent
from Zepto
order by discountPercent desc
limit 10;

-- what are the  product with high MRP but out of stock
select distinct name, mrp
from zepto_v2
where outOfStock = TRUE and mrp > 300
order by mrp desc;

-- calculate Estimated Revenue for each category
select category,
sum(discountedSellingPrice * availableQuantity) As total_revenue
from zepto_v2
group by Category
order by total_revenue;


-- find out all product where Mrp is greater than rs500 and discount is less than 10%
select distinct name, mrp,discountPercent
from zepto_v2
where mrp > 500 and discountPercent < 10
order by mrp desc, discountPercent desc;

-- identify the top 5 categoryofferingthe highest average dis count percentage
select category,
round(Avg(discountPercent),2) as avg_discount
from zepto_v2
group by Category
order by avg_discount desc
limit 5;


-- find the price per gramfro product above  100g  and sort by best values
select distinct name,weightInGms,discountedSellingPrice,
round(discountedSellingPrice/weightInGms, 2) as price_per_gram
from zepto_v2
where weightInGms >=100
order by price_per_gram;

-- group the products into category like low , medium ,bulk
select distinct name, weightInGms,
case when weightInGms < 1000 then 'low'
	 when weightInGms < 5000 then 'medium'
     else 'bulk'
     end as weight_category
from zepto_v2;

-- what is the  total inventory weight per category
select category,
sum(weightInGms  * availableQuantity) as total_weight
from zepto_v2
group by Category
order by total_weight;