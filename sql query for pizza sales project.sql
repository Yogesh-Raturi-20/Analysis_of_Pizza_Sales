-- CREATE A TABLE TO ACCESS DATA FROM CSV FILES

DROP TABLE IF EXISTS pizza_sales;
CREATE TABLE pizza_sales(
	pizza_id	INT,
	order_id	INT,
	pizza_name_id	VARCHAR(50),
	quantity	SMALLINT,
	order_date	DATE,
	order_time	TIME,
	unit_price	FLOAT,
	total_price	FLOAT,
	pizza_size	VARCHAR(50),
	pizza_category	VARCHAR(50),
	pizza_ingredients	VARCHAR(200),
	pizza_name	VARCHAR(50)
);

--SET DateStyle = 'ISO, DMY';


COPY pizza_sales(pizza_id,order_id,pizza_name_id,quantity,order_date,order_time,unit_price,	total_price,	pizza_size,	pizza_category,	pizza_ingredients,pizza_name)
FROM 'F:\pizza_sales.csv'
CSV HEADER;

SELECT * FROM pizza_sales;


-------- KPI'S REQUIREMENT QUERIES ----------


-- 1. Total Revenue

SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales; 

--2.Average Order Values

SELECT SUM(total_price)/COUNT(DISTINCT order_id) AS Average_Order_Value FROM pizza_sales;

--3. Total Pizza Sold

SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales;

--4. Total Orders

SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;

--5. Average Pizzas Per Orders

SELECT CAST(CAST(SUM(quantity)AS DECIMAL(10,2))/ CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2)) AS AVG_PIZZAS_PER_ORDER FROM pizza_sales;


--------- CHART REQUIREMENT QUERIES ------------

--1. Daily Trend For Total Orders

SELECT TRIM(TO_CHAR(order_date, 'Day')) AS Order_day , COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY TRIM(TO_CHAR(order_date, 'Day'));

--2. Hour Trend For Total Orders

SELECT TRIM(TO_CHAR(order_time, 'HH24')) AS Order_Hour , COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY TRIM(TO_CHAR(order_time,'HH24'))
ORDER BY TRIM(TO_CHAR(order_time,'HH24'));

--3. Percentage Of Sales By Pizza Category

SELECT pizza_category, CAST(SUM(total_price)*100 /(SELECT SUM(total_price) FROM pizza_sales WHERE EXTRACT(MONTH FROM order_date)=1 ) AS DECIMAL(10,2)) AS TCP FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) =1
GROUP BY pizza_category
ORDER BY TCP DESC;

--4. Percenatage Of Sales By Pizza Size

SELECT pizza_size, CAST(SUM(total_price)*100/(SELECT SUM(total_price) FROM pizza_sales WHERE EXTRACT(QUARTER FROM order_date) =1) AS DECIMAL(10,2)) AS PCT 
FROM pizza_sales
WHERE EXTRACT(QUARTER FROM order_date) =1
GROUP BY pizza_size
ORDER BY PCT DESC ;

--5. Total pizzas sold by pizza category

SELECT pizza_category , SUM(quantity) AS Total_Pizza_Sold FROM pizza_sales
GROUP BY pizza_category;

--6. Top 5 Best Sellers By Total Pizzas Sold

SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold 
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC LIMIT 5;

--7. Bottom t Worst Sellers By Total Pizzas Sold

SELECT pizza_name , SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) = 1
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC LIMIT 5;











