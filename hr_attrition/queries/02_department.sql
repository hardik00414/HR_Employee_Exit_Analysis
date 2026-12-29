SELECT department, COUNT(*) AS employees,
       SUM(CASE WHEN status = 'Left' THEN 1 ELSE 0 END) AS exits,
       ROUND(100.0 * SUM(CASE WHEN status = 'Left' THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS exit_share_pct
FROM employees
GROUP BY department
ORDER BY exit_share_pct DESC;
