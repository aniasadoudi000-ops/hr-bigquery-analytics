-- Taux d'attrition et classement des metiers par effectif au sein de chaque departement
-- Window function : RANK() OVER PARTITION BY

SELECT
  Department,
  JobRole,
  COUNT(*) AS headcount,
  ROUND(100.0 * SUM(CASE WHEN Attrition THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
  ROUND(AVG(MonthlyIncome), 0) AS avg_income,
  RANK() OVER (PARTITION BY Department ORDER BY COUNT(*) DESC) AS role_rank_in_dept
FROM `genai-m1-course-ania.hr_attrition.raw_attrition`
GROUP BY Department, JobRole
ORDER BY Department, role_rank_in_dept
