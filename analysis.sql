-- 1. Overall portfolio default rate
SELECT COUNT(*) AS total_loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans;

-- 2. Default rate by credit grade
SELECT grade, COUNT(*) AS loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans
GROUP BY grade
ORDER BY grade;

-- 3. Default rate by loan purpose
SELECT purpose, COUNT(*) AS loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans
GROUP BY purpose
ORDER BY default_rate_pct DESC;

-- 4. Default rate by income band
SELECT CASE
         WHEN annual_inc < 30000 THEN '1. Under 30k'
         WHEN annual_inc < 60000 THEN '2. 30k-60k'
         WHEN annual_inc < 100000 THEN '3. 60k-100k'
         ELSE '4. Over 100k' END AS income_band,
       COUNT(*) AS loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans
GROUP BY income_band
ORDER BY income_band;

-- 5. Default rate by DTI band
SELECT CASE
         WHEN dti < 10 THEN '1. Under 10'
         WHEN dti < 20 THEN '2. 10-20'
         WHEN dti < 30 THEN '3. 20-30'
         ELSE '4. Over 30' END AS dti_band,
       COUNT(*) AS loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans
GROUP BY dti_band
ORDER BY dti_band;

-- 6. Default rate by loan term
SELECT term, COUNT(*) AS loans,
       ROUND(100.0 * SUM(default_flag) / COUNT(*), 2) AS default_rate_pct
FROM loans
GROUP BY term;