-- Q1 Frequently Used Payment Method
SELECT 
    payment_method, SUM(quantity) AS No_Quantity, COUNT(*)
FROM
    walmart_cln
GROUP BY payment_method;

-- Q2 Number of brances In each city
SELECT 
    City, COUNT(DISTINCT Branch)
FROM
    walmart_cln
GROUP BY City;

-- Q3 Identify the highest-rated category in each branch And Display the branch, category, and avg rating
SELECT 
    Branch, category, Avg_rating, Ranking 
FROM (
    SELECT
    Branch, category, 
        AVG(rating) AS Avg_rating,
        RANK() OVER (PARTITION BY Branch ORDER BY AVG(rating) DESC) AS Ranking
    FROM
    walmart_cln
    GROUP BY
    Branch, category) AS Ranked
WHERE Ranking = 1;

-- Q4 Identify the busiest day for each branch based on the number of transactions
SELECT 
    Branch, Day_name, No_transication, Ranking 
FROM (
    SELECT 
        Branch,
        DAYNAME(date) AS Day_name,
        COUNT(*) AS No_transication,
        RANK() OVER (PARTITION BY Branch ORDER BY COUNT(*) DESC) AS Ranking
    FROM 
        walmart_cln 
    GROUP BY  
        Branch, Day_name
) AS transaction
WHERE Ranking = 1;
   
   -- Q5 Calculate the total quantity of items sold per payment method
SELECT 
    payment_method, SUM(quantity)
FROM
    walmart_cln
GROUP BY payment_method;

-- Q6 Determine the average, minimum, and maximum rating of categories for each city
SELECT 
    City,
    category,
    ROUND(AVG(rating), 2) AS Avg_rating,
    MIN(rating) AS Max_rating,
    MAX(rating) AS Max_rating
FROM
    walmart_cln
GROUP BY City , category;

-- Q7 Calculate the total profit for each category
SELECT 
    category,
    ROUND(SUM(unit_price * profit_margin * quantity),
            2) AS Total_profit
FROM
    walmart_cln
GROUP BY category
ORDER BY Total_profit DESC;
 
-- Q8 Determine the most common payment method for each branch
select Branch , payment_method,Transication,Ranking
from
(select Branch, payment_method,count(*) as Transication
,rank() over (partition by Branch order by count(*)) as Ranking
from walmart_cln
group by Branch,payment_method) as tbl
where Ranking=1;

-- Q9 Categorize sales into Morning, Afternoon, and Evening shifts
SELECT 
    Branch,
    CASE
        WHEN HOUR(TIME(time)) < 12 THEN 'Morning'
        WHEN HOUR(TIME(time)) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS num_invoice
FROM
    walmart_cln
GROUP BY Branch , shift
ORDER BY num_invoice DESC;

-- Q10 Identify the 5 branches with the highest revenue decrease ratio from last year to current year (e.g., 2022 to 2023)
WITH revenue_2022 AS (
    SELECT Branch, SUM(total_price) AS revenue 
    FROM walmart_cln
    WHERE YEAR(date) = 2022 
    GROUP BY Branch
),
revenue_2023 AS (
    SELECT Branch, SUM(total_price) AS revenue 
    FROM walmart_cln
    WHERE YEAR(date) = 2023 
    GROUP BY Branch
)
SELECT 
    revenue_2022.Branch,
    revenue_2023.revenue AS Current_year,
    revenue_2022.revenue AS Last_year,
    ROUND(((revenue_2022.revenue - revenue_2023.revenue) / revenue_2022.revenue) * 100, 2) AS Revenue_Decrease
FROM 
    revenue_2022 
JOIN 
    revenue_2023 ON revenue_2022.Branch = revenue_2023.Branch
WHERE 
    revenue_2022.revenue > revenue_2023.revenue
ORDER BY 
    Revenue_Decrease DESC ;