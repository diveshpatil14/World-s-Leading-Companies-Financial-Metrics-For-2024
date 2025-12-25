CREATE DATABASE WTC_FINANCIAL_ANALYSIS;
USE WTC_FINANCIAL_ANALYSIS;

-- Select the top 10 companies by Market Cap.

SELECT 
    *
FROM
    market_cap
ORDER BY marketcap DESC
LIMIT 10;

-- Find all companies with revenue greater than $100 billion.

SELECT 
    *
FROM
    revenue
WHERE
    revenue_ttm > 100000000000
ORDER BY revenue_ttm ASC;

-- Display the top 5 companies by Dividend Yield where the Dividend Yield is greater than 3%.

SELECT 
    *
FROM
    dividend_yield
WHERE
    dividend_yield_ttm > 3
ORDER BY dividend_yield_ttm DESC
LIMIT 5;

-- Count the total number of companies in the Companies_ranked_by_Earnings table.

SELECT 
    COUNT(*) AS total_companies
FROM
    earnings;
    
-- Find all companies with a P/E ratio greater than 5.

SELECT 
    *
FROM
    pe_ratio
WHERE
    pe_ratio_ttm > 5
ORDER BY names ASC;


-- Find all unique industries (assuming there’s an Industry column) in the Companies_ranked_by_P_E_ratio table.

SELECT DISTINCT
    NAMES
FROM
    PE_RATIO;

-- Find all companies whose names start with the letter 'A' IN EARNINGS TABLE.

SELECT 
    NAMES
FROM
    EARNINGS
WHERE
    NAMES LIKE 'A%'
ORDER BY NAMES ASC;

-- List the top 3 companies with the highest earnings.

SELECT 
    *
FROM
    EARNINGS
ORDER BY EARNINGS_TTM DESC
LIMIT 3;

-- Calculate and display the revenue in billions for each company in the Companies_ranked_by_Revenue table.

SELECT 
    NAMES,
    REVENUE_TTM,
    (REVENUE_TTM / 100000000000) AS REVENUE_IN_BILLION
FROM
    REVENUE
ORDER BY NAMES ASC;

-- Find companies with a NULL P/E ratio (if missing data exists).

SELECT 
    *
FROM
    PE_RATIO
WHERE
    PE_RATIO_TTM IS NULL;

-- Find companies with a NOT NULL REVENUE (if missing data exists).

SELECT 
    *
FROM
    REVENUE
WHERE
    REVENUE_TTM IS NOT NULL;
    
-- Find companies with Market Cap greater than $500 billion and P/E ratio less than 20 by joining the respective tables.

SELECT 
    MARKET_CAP.RANK_NO,
    MARKET_CAP.NAMES,
    MARKET_CAP.MARKETCAP,
    PE_RATIO.PE_RATIO_TTM
FROM
    market_cap
        JOIN
    PE_RATIO ON MARKET_CAP.NAMES = PE_RATIO.NAMES
WHERE
    marketcap > 500000000000
        AND PE_RATIO_TTM < 20;


-- Find the total revenue for each industry where the total revenue is greater than $1 BILLION.

SELECT 
    NAMES, SUM(REVENUE_TTM) AS TOTAL_REVENUE
FROM
    REVENUE            -- HERE ALSO WE CAN USED THE WHERE CLAUSE FUNCATIO THEY ALSO GIVE SAME ANS
GROUP BY NAMES
HAVING TOTAL_REVENUE > 100000000000
ORDER BY NAMES ASC;

-- For each company, find the difference between its revenue and the average revenue of all companies.


SELECT 
    NAMES,
    REVENUE_TTM,
    (SELECT 
            AVG(REVENUE_TTM)
        FROM
            REVENUE) AS REVENUE_DIFFERENCE
FROM
    REVENUE
GROUP BY NAMES , REVENUE_TTM
ORDER BY NAMES ASC;

-- Find the companies that have the highest earnings, market cap, and P/E ratio by joining three tables.

SELECT 
    EARNINGS.EARNINGS_TTM,
    MARKET_CAP.MARKETCAP,
    PE_RATIO.PE_RATIO_TTM
FROM
    EARNINGS
        JOIN
    MARKET_CAP ON EARNINGS.NAMES = MARKET_CAP.NAMES
        JOIN
    PE_RATIO ON MARKET_CAP.NAMES = PE_RATIO.NAMES
ORDER BY EARNINGS_TTM DESC , MARKETCAP DESC , PE_RATIO_TTM DESC
LIMIT 10;


-- Write a query to join Companies_ranked_by_Earnings and Companies_ranked_by_Revenue to find the earnings and revenue of the same companies.

SELECT 
    EARNINGS.NAMES AS RANK_BY_EARNING_NAMES,
    REVENUE.NAMES AS RANK_BY_REVENUE_NAMES,
    EARNINGS.EARNINGS_TTM,
    REVENUE.REVENUE_TTM
FROM
    EARNINGS
        JOIN
    REVENUE ON EARNINGS.NAMES = REVENUE.NAMES
WHERE
    EARNINGS.NAMES = REVENUE.NAMES
ORDER BY EARNINGS.NAMES DESC , REVENUE.NAMES DESC
LIMIT 10;                                          -- I FOUND ONLY THE TOP 10 COMPANIES...


-- Find the average market cap for companies grouped by industry (assuming there’s an Industry column).

SELECT 
    MARKET_CAP.NAMES, AVG(MARKETCAP) AS TOTAL_AVG
FROM
    MARKET_CAP
GROUP BY MARKET_CAP.NAMES
ORDER BY TOTAL_AVG DESC;

-- Find companies whose dividend yield is above the average dividend yield of all companies.

SELECT 
    NAMES, DIVIDEND_YIELD_TTM
FROM
    DIVIDEND_YIELD
WHERE
    DIVIDEND_YIELD_TTM > (SELECT 
            AVG(DIVIDEND_YIELD_TTM)
        FROM
            DIVIDEND_YIELD);
            
-- Calculate the total earnings for companies grouped by industry names,symbol,country (assuming Industry is a column).

SELECT 
    EARNINGS.NAMES,
    EARNINGS.SYMBOL,
    EARNINGS.COUNTRY,
    SUM(EARNINGS_TTM) AS TOTAL_EARNINGS
FROM
    EARNINGS
GROUP BY EARNINGS.NAMES , EARNINGS.SYMBOL , EARNINGS.COUNTRY
ORDER BY EARNINGS.NAMES DESC
LIMIT 20;

-- Find companies with market caps above the average market cap of all companies.

SELECT 
    NAMES, MARKETCAP
FROM
    MARKET_CAP
WHERE
    MARKETCAP > (SELECT 
            AVG(MARKETCAP)
        FROM
            MARKET_CAP)
ORDER BY NAMES ASC , MARKETCAP DESC;


-- Find industries (assuming an Industry column) with an average P/E ratio greater than 5.

SELECT 
    NAMES, AVG(PE_RATIO_TTM)
FROM
    PE_RATIO
GROUP BY NAMES
HAVING AVG(PE_RATIO_TTM) > 5
ORDER BY NAMES ASC; 

-- Retrieve the 6th to 10th largest companies by revenue.

SELECT 
    *
FROM
    REVENUE
ORDER BY REVENUE_TTM DESC
LIMIT 5 OFFSET 5;


-- Use a self-join to compare companies within the same industry and find companies with higher earnings than others in the same industry.

SELECT 
    E1.NAMES,
    E2.EARNINGS_TTM,
    E1.NAMES AS COMPARED_COMPANY,
    E2.EARNINGS_TTM AS COMPARED_EARNINGS
FROM
    EARNINGS AS E1
        JOIN
    EARNINGS AS E2 ON E1.NAMES = E2.NAMES
        AND E1.EARNINGS_TTM = E2.EARNINGS_TTM;
        
-- companies with market caps greater than $500 billion and companies with dividend yields greater than 4%.


SELECT 
    MARKET_CAP.NAMES,
    MARKET_CAP.MARKETCAP,
    DIVIDEND_YIELD.DIVIDEND_YIELD_TTM
FROM
    MARKET_CAP
        JOIN
    DIVIDEND_YIELD ON MARKET_CAP.NAMES = DIVIDEND_YIELD.NAMES
WHERE
    MARKETCAP > 500000000000
        AND DIVIDEND_YIELD_TTM > 4;


-- Combine the results of companies with market caps greater than $500 billion and companies with dividend yields greater than 4%.


SELECT 
    NAMES, MARKETCAP
FROM
    MARKET_CAP
WHERE
    MARKETCAP > 500000000000 
UNION SELECT 
    NAMES, DIVIDEND_YIELD_TTM
FROM
    DIVIDEND_YIELD
WHERE
    DIVIDEND_YIELD_TTM > 4
ORDER BY NAMES ASC;

-- Find the company with the highest earnings among those that have a market cap greater than the average market cap.

SELECT 
    MARKET_CAP.NAMES,
    MARKET_CAP.MARKETCAP,
    MAX(EARNINGS_TTM) AS HIGHEST_EARNINGS
FROM
    MARKET_CAP
        JOIN
    EARNINGS ON MARKET_CAP.RANK_NO = MARKET_CAP.RANK_NO
GROUP BY MARKET_CAP.NAMES , MARKET_CAP.MARKETCAP
HAVING MARKET_CAP.MARKETCAP > (SELECT 
        AVG(MARKETCAP)
    FROM
        MARKET_CAP)
ORDER BY HIGHEST_EARNINGS DESC
LIMIT 10;

-- Categorize companies based on their P/E ratio into three categories: 'Low', 'Medium', and 'High'.


SELECT 
    RANK_NO,
    PE_RATIO_TTM,
    CASE
        WHEN PE_RATIO_TTM < 4 THEN 'PE_RATIO_TTM IS LOW'
        WHEN PE_RATIO_TTM BETWEEN 4 AND 6 THEN 'PE_RATIO_TTM IS MEDIUM'
        ELSE 'PE_RATIO_TTM IS HIGH'
    END AS PE_CATEGORY
FROM
    PE_RATIO;
    

-- Find the difference in market cap between consecutive companies ranked by market cap using window functions.

SELECT NAMES, MarketCap,
LAG(MarketCap, 1) OVER (ORDER BY MarketCap DESC) AS Previous_Market_Cap,
(MarketCap - LAG(MarketCap, 1) OVER (ORDER BY MarketCap DESC)) AS Market_Cap_Difference
FROM MARKET_CAP;

-- Use window functions to rank companies by earnings within each industry.

SELECT RANK_NO, NAMES, EARNINGS_TTM,
RANK () OVER (PARTITION BY NAMES ORDER BY EARNINGS_TTM DESC)AS RANKWISE_EARNINGS
FROM EARNINGS;

-- Find the top 3 companies by market cap in each industry.

SELECT 
    NAMES, MAX(MARKETCAP)
FROM
    MARKET_CAP
GROUP BY NAMES
LIMIT 3;

SELECT                             -- THIS QUERY ALSO GIVES THE SAME ANS OP FOLLOWING QUESTION...
    NAMES, MARKETCAP
FROM
    MARKET_CAP
ORDER BY MARKETCAP DESC
LIMIT 3;

-- Use a CTE
-- to calculate the cumulative market cap of companies 
-- ranked by market cap.

WITH CUMULATIVEMARKETCAP AS(
SELECT NAMES, MARKETCAP, 
SUM(MARKETCAP) OVER (ORDER BY MARKETCAP DESC) CUMULATIVE_CAP
FROM MARKET_CAP
)
SELECT * FROM CUMULATIVEMARKETCAP;


-- Use a window function to rank companies by dividend yield.

SELECT RANK_NO, NAMES,DIVIDEND_YIELD_TTM,
RANK() OVER(ORDER BY DIVIDEND_YIELD_TTM DESC) AS DIVIDEND_RANK
FROM DIVIDEND_YIELD;

--  Find the top 3 companies by earnings in each industry (assuming there’s an Industry column).

SELECT * FROM EARNINGS
ORDER BY EARNINGS_TTM DESC
LIMIT 3;

SELECT NAMES, Earnings_TTM
FROM Earnings AS t1
WHERE (SELECT COUNT(*) FROM Earnings AS t2
       WHERE t2.NAMES= t1.NAMES AND t2.Earnings_TTM > t1.Earnings_TTM) < 3;
       
--  Write a query using a CTE to calculate cumulative DIVIDEND YIELD for companies ranked by DIVIDEND YIELD.

WITH CUMULATIVE_DIVIDEND_YIELD AS (
SELECT RANK_NO , NAMES,DIVIDEND_YIELD_TTM,
SUM(DIVIDEND_YIELD_TTM) OVER (ORDER BY DIVIDEND_YIELD_TTM DESC ) AS DIVIDEND_RANK
FROM DIVIDEND_YIELD
)
SELECT * FROM CUMULATIVE_DIVIDEND_YIELD;

-- Create a recursive query to calculate a running total of earnings for the companies.

SET SESSION cte_max_recursion_depth = 2000;

WITH RECURSIVE RUNNINGEARNINGS  AS (
SELECT RANK_NO ,NAMES, EARNINGS_TTM, EARNINGS_TTM AS RUNNING_TOTAL_EARNINGS 
FROM EARNINGS 
WHERE RANK_NO = 1

UNION ALL

SELECT E.RANK_NO,E.NAMES,E.EARNINGS_TTM, RE.RUNNING_TOTAL_EARNINGS + E.EARNINGS_TTM AS RUNNING_TOTAL_EARNINGS
FROM EARNINGS AS E
JOIN RUNNINGEARNINGS AS RE 
ON E.RANK_NO = RE.RANK_NO + 1
)
SELECT  RANK_NO ,NAMES,EARNINGS_TTM ,RUNNING_TOTAL_EARNINGS FROM RUNNINGEARNINGS
ORDER BY RANK_NO;  
-- Write a query to find companies that are in the top 5 for both Market Cap and Revenue.

SELECT 
    *
FROM
    REVENUE
        JOIN
    MARKET_CAP ON MARKET_CAP.NAMES = REVENUE.NAMES
ORDER BY MARKET_CAP.MARKETCAP DESC , REVENUE.REVENUE_TTM DESC
LIMIT 5;


SELECT                                        -- IN THIS QUERY ONLY SHOW THW 5 ROW
    M.NAMES, M.MarketCap, R.Revenue_TTM
FROM
    (SELECT 
        *
    FROM
        Market_Cap
    ORDER BY MarketCap DESC
    LIMIT 5) AS M
        JOIN
    (SELECT 
        *
    FROM
        Revenue
    ORDER BY Revenue_TTM DESC
    LIMIT 5) AS R ON M.NAMES = R.NAMES;


















