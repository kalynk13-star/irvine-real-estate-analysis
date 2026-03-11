--- Seasonal analysis with month over month change
--- Compares average and median to identify outlier distortion
--- Source: Zillow home values dataset via Zillow
--- Filtered to historical data only (excludes forecast rows)

--- Findings: Median reveals cleaner seasonal pattern than average
--- February median -0.49% is the only meaningful dip
--- March median +3.33% shows genuine spring bounce
--- April median -1.78% shows brief correction
--- May through August essentially flat to slightly negative
--- September through December steady modest positive

--- Note: Average and median diverge most in March and April
--- Average understated March bounce, understated April correction
--- Median is more reliable as it reduces impact of outlier years

--- Methodology: PERCENTILE_CONT(0.5) used for median calculation
--- Separated into CTEs to avoid window function/GROUP by conflict
--- LAG() calculates month over month percentage change
--- January shows null for MoM change as no prior month
--- Approximately 25 data points per month (one per year 2000-2025)

WITH monthly_values AS(
  SELECT
    EXTRACT(MONTH FROM date) AS month_number, 
    FORMAT_DATE('%B', date) AS month_name,
    value
  FROM project-b19ee107-f1f3-4054-940.irvine_real_estate.irvine_historical_and_forecast
  WHERE data_type = 'Historical'
),

monthly_median_raw AS(
  SELECT
    month_number,
    month_name,
    ROUND(PERCENTILE_CONT(value, 0.5) OVER (PARTITION BY month_number), 0) AS median_home_value
  FROM monthly_values
),

monthly_median AS(
  SELECT DISTINCT
    month_number,
    month_name,
    median_home_value
  FROM monthly_median_raw
),

monthly_avg AS(
  SELECT
    month_number,
    month_name,
    ROUND(AVG(value), 0) AS avg_home_value
  FROM monthly_values
  GROUP BY month_number, month_name
)

SELECT
  a.month_number,
  a.month_name,
  a.avg_home_value,
  m.median_home_value,
  ROUND(
    (a.avg_home_value - LAG(a.avg_home_value) OVER (ORDER BY a.month_number))/ LAG(a.avg_home_value) OVER (ORDER BY a.month_number) * 100 , 2) AS pct_mom_change_avg,
  ROUND(
    (m.median_home_value - LAG(m.median_home_value) OVER (ORDER BY a.month_number)) / LAG(m.median_home_value) OVER (ORDER BY a.month_number) * 100 , 2) AS pct_mom_change_median
FROM monthly_avg a
JOIN monthly_median m ON a.month_number = m.month_number
ORDER BY a.month_number
