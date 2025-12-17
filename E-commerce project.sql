select * from sales;

select Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date,
count(*) as duplicate
from sales
group by Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date
having count(*)>1;

alter table sales
add column temp_id int auto_increment primary key;

delete t1
from sales t1
join sales t2
on 
    t1.Order_ID=t2.Order_ID and
    t1.Customer_ID=t2.Customer_ID and
    t1.Gender=t2.Gender and
    t1.Age=t2.Age and
    t1.State=t2.State and
    t1.Product_Category=t2.Product_Category and
    t1.Quantity=t2.Quantity and
    t1.Amount=t2.Amount and
    t1.Order_Date=t2.Order_Date 
where t1.temp_id>t2.temp_id;

select count(*) as 'total rows',
count(distinct Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date) as 'Unique row'
from sales;


select Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date,
count(*) as duplicate
from sales
group by Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date
having count(*)>1;

alter table sales
add column temp_id int auto_increment primary key;

describe sales;

delete t1
from sales t1
join sales t2
on 
    t1.Order_ID=t2.Order_ID and
    t1.Customer_ID=t2.Customer_ID and
    t1.Gender=t2.Gender and
    t1.Age=t2.Age and
    t1.State=t2.State and
    t1.Product_Category=t2.Product_Category and
    t1.Quantity=t2.Quantity and
    t1.Amount=t2.Amount and
    t1.Order_Date=t2.Order_Date 
where t1.temp_id>t2.temp_id;

select count(*) as 'total rows',
count(distinct Order_ID,Customer_ID,Gender,Age,State,Product_Category,Quantity,Amount,Order_Date) as 'Unique row'
from sales;

describe sales;

UPDATE sales
SET Amount = NULL
WHERE Amount = '';

select count(*) as 'Nulls'
from sales
where Amount is null;

update sales
set Amount = replace(Amount, ' INR', '')
where Amount like '%INR';
 
select * from sales;

ALTER TABLE sales
MODIFY Amount DECIMAL(10,2);

UPDATE sales
SET Amount = (
    SELECT avg_amount 
    FROM (SELECT AVG(Amount) AS avg_amount FROM sales) AS t
)
WHERE Amount IS NULL;

select count(*) as 'Nulls'
from sales
where Amount is null;

select * from sales;

select Gender, count(*)
from sales
group by Gender;


UPDATE sales s
JOIN (
    SELECT 
        temp_id,
        Gender,
        LAG(Gender) OVER (ORDER BY temp_id) AS prev_gender
    FROM sales
) t ON s.temp_id = t.temp_id
SET s.Gender = t.prev_gender
WHERE s.Gender = 'Other';

select count(*) as 'Nulls'
from sales
where Gender is null;

select * from sales;

update sales
set Gender = 'Female'
where temp_id= 1;

alter table sales
add column age_bucket varchar(20);

update sales
set age_bucket =
   case 
        when Age between 0 and 17 then '0-17'
        when Age between 18 and 25 then '18-25'
        when Age between 26 and 35 then '26-35'
        when Age between 36 and 45 then '36-45'
        when Age between 46 and 60 then '46-60'
        when Age > 60 and Age < 100 then '60+'
        else 'Unknown'
   end;

select * from sales;

select age_bucket, count(*)
from sales
group by age_bucket;

describe sales;

alter table sales
add column order_date_t date;

update sales
set order_date_t= str_to_date(Order_Date, '%d-%m-%Y');

alter table sales
drop column Order_Date;

alter table sales
rename column order_date_t to Order_Date;

select count(*) as 'Nulls'
from sales
where Gender is null;

alter table sales
drop column temp_id;

select * from sales;



















