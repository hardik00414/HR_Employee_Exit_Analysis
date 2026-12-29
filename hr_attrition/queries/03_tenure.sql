SELECT CASE WHEN tenure_years <= 2 THEN '0-2 years'
            WHEN tenure_years <= 5 THEN '3-5 years'
            ELSE '6+ years' END AS tenure_band,
       COUNT(*) AS employees,
       SUM(CASE WHEN status = 'Left' THEN 1 ELSE 0 END) AS exits,
       ROUND(100.0 * SUM(CASE WHEN status = 'Left' THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS exit_share_pct
FROM employees
GROUP BY tenure_band
ORDER BY tenure_band;
