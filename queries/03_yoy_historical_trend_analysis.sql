--- Year over year Irvine home value trend
--- LAG looks back one year to calculate annual change
--- Findings: Irvine home values have more than quadrupled since 2000 - from $310K to $1.5M on average - but the path wasn't linear. Two distinct boom cycles separated by a prologned post-2008 correction reveal a market that rewards long term holding but punishes short term timing. Median and average diverge most significantly i8n 2023 - while average home values grew 4.57%, median growth was just .96% - suggesting a small number of high value transactions masked a largely flat market for typical Irvine homes.

WITH yearly_values AS(
  SELECT
    EXTRACT(YEAR FROM date) AS year, value
  FROM project-b19ee107-f1f3-4054-940.irvine_real_estate.irvine_historical_and_forecast
  WHERE data_type = 'Historical'
),

yearly_median_raw AS(
  SELECT
    year,
    ROUND(PERCENTILE_CONT(value, 0.5) OVER(PARTITION BY year), 0) AS median_home_value
  FROM yearly_values
),

yearly_median AS(
  SELECT DISTINCT
    year,
    median_home_value
  FROM yearly_median_raw
),

yearly_avg AS(
  SELECT
    year,
    ROUND(AVG(value), 0) AS avg_home_value
  FROM yearly_values
  GROUP BY year
)

SELECT
  a.year,
  a.avg_home_value,
  m.median_home_value,
  ROUND(
    (a.avg_home_value - LAG (a.avg_home_value) OVER (ORDER BY a.year)) / LAG(a.avg_home_value) OVER (ORDER BY a.year) * 100 , 2) AS pct_yoy_change_avg,
  ROUND(
    (m.median_home_value - LAG(m.median_home_value)OVER (ORDER BY m.year))/ LAG(m.median_home_value) OVER (ORDER BY m.year) * 100, 2) AS pct_yoy_change_median
FROM yearly_avg a
JOIN yearly_median m ON a.year = m.YEAR
ORDER BY a.year
