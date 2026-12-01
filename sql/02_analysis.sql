-- Bank Marketing Campaign Analysis
-- Step 2: analysis queries. Expected results are in the comments.
USE bank_marketing;

-- Q1. Overall conversion rate
SELECT
    COUNT(*) AS total_calls,
    SUM(y = 'yes') AS subscribed,
    ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns;
-- Expected: 41188 | 4640 | 11.27

-- Q2. Conversion by job (best to worst)
SELECT job,
       COUNT(*) AS calls,
       ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY job
ORDER BY conversion_pct DESC;
-- Expected top rows: student 31.43 | retired 25.23 | unemployed 14.20
-- Expected bottom row: blue-collar 6.89

-- Q3. Conversion by education
SELECT education,
       COUNT(*) AS calls,
       ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY education
ORDER BY conversion_pct DESC;
-- Expected: university.degree 13.72 (12168 calls); basic.9y lowest big group 7.82

-- Q4. Conversion by contact month
SELECT month,
       COUNT(*) AS calls,
       ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY month
ORDER BY conversion_pct DESC;
-- Expected top: mar 50.55 (546 calls) | dec 48.90 | sep 44.91 | oct 43.87
-- Expected bottom: may 6.43 (13769 calls - the busiest month converts worst)

-- Q5. Conversion by contact channel
SELECT contact,
       COUNT(*) AS calls,
       ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY contact;
-- Expected: cellular 14.74 (26144) | telephone 5.23 (15044)

-- Q6. Does a previous campaign result matter?
SELECT poutcome,
       COUNT(*) AS calls,
       ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY poutcome;
-- Expected: success 65.11 (1373) | failure 14.23 | nonexistent 8.83

-- Q7. Conversion by age band
SELECT
    CASE
        WHEN age <= 25 THEN '18-25'
        WHEN age <= 35 THEN '26-35'
        WHEN age <= 45 THEN '36-45'
        WHEN age <= 60 THEN '46-60'
        ELSE '60+'
    END AS age_band,
    COUNT(*) AS calls,
    ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY age_band
ORDER BY conversion_pct DESC;
-- Expected: 60+ 45.49 (910) | 18-25 20.89 | 26-35 11.72 | 46-60 9.56 | 36-45 8.51

-- Q8. Contacted in a previous campaign vs never contacted
-- (pdays = 999 is a code meaning "never contacted before", not real days)
SELECT
    CASE WHEN pdays = 999 THEN 'never contacted before'
         ELSE 'contacted before' END AS history,
    COUNT(*) AS calls,
    ROUND(SUM(y = 'yes') / COUNT(*) * 100, 2) AS conversion_pct
FROM campaigns
GROUP BY history;
-- Expected: contacted before 63.83 (1515 calls) | never contacted before 9.26 (39673)
