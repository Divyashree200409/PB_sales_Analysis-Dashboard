Create database Polar_bear_icecream;
use Polar_bear_icecream;

select count(*)
from icecream_sales;

select sum(Total_sales) as Total_Revenue From icecream_sales;

select round(avg(Total_sales),2) as Avg_order_value
from icecream_sales;

select sum(Quantity) as Total_icreams_sold From icecream_sales;

select round(avg(Quantity),2) as Avg_icecream_per_order
from icecream_sales;

select product,sum(quantity) as total_quantity_sold
from icecream_sales
group by product
order by Total_quantity_sold desc;

SELECT
    Payment_Mode,
    COUNT(*) AS Total_Orders,
    SUM(Total_Sales) AS Total_Revenue
FROM icecream_sales
GROUP BY Payment_Mode
ORDER BY Total_Revenue DESC;

SELECT
    MONTHNAME(Order_Date) AS Month_Name,
    MONTH(Order_Date) AS Month_Number,
    SUM(Total_Sales) AS Monthly_Revenue
FROM icecream_sales
GROUP BY
    MONTHNAME(Order_Date),
    MONTH(Order_Date)
ORDER BY Month_Number;

SELECT
    Customer_Type,
    COUNT(*) AS Total_Orders,
    SUM(Total_Sales) AS Total_Revenue
FROM icecream_sales
GROUP BY Customer_Type
ORDER BY Total_Revenue DESC;


SELECT
    Order_Date,
    SUM(Total_Sales) AS Daily_Revenue
FROM icecream_sales
GROUP BY Order_Date
ORDER BY Daily_Revenue DESC;

