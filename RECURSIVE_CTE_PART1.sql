
Find the total Sales Per Customer (Standalone CTE)
with cte_total_sales as(
select 
customerid,
sum(sales) as totalsales
from sales.orders
group by customerid)
select  
c.customerid,
c.firstname,
c.lastname,
isnull(cte.totalsales,0) as totalsales
from sales.customers as c
left join cte_total_sales as cte
on c.customerid=cte.customerid
