-- Taux d'attrition par quartile de salaire mensuel
-- Demontre : CTE + window function NTILE, dry-run avant execution

WITH quartiles AS (
  SELECT
    MonthlyIncome,
    Attrition,
    NTILE(4) OVER (ORDER BY MonthlyIncome) AS income_quartile
  FROM `genai-m1-course-ania.hr_attrition.raw_attrition`
)
SELECT
  income_quartile,
  ROUND(AVG(MonthlyIncome), 0) AS avg_income_in_quartile,
  ROUND(100.0 * SUM(CASE WHEN Attrition THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
  COUNT(*) AS headcount
FROM quartiles
GROUP BY income_quartile
ORDER BY income_quartile
