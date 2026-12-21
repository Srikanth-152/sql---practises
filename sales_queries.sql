--Show the product IDs, product names, prices, and the total number of orders.
SELECT 
productID,
product,
price,
(select count(*) from sales.orders)as totalorders
from Sales.products---- this is the subquery using select clause
