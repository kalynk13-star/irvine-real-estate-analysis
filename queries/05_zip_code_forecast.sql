--- Projected growth by Irvine zip code
--- Using average monthly growth to normalize uneven forecast periods; based on 2-3 months of Zillow forecast data, directional only
--- Only 2-3 data points per zip code; used average instead of median due to small quantity of data points
--- Findings: Turtle Ridge, Turtle Rock, Quail Hill area to appreciate the most over the next 3 months, followed by Orchard Hills

SELECT
  RegionName AS zip_code,
  COUNT(*) AS forecast_months,
  ROUND(AVG(Forecast), 2) AS avg_monthly_pct_growth,
  ROUND(SUM(Forecast), 2) AS total_pct_growth
FROM project-b19ee107-f1f3-4054-940.irvine_real_estate.irvine_zip_forecast
GROUP BY RegionName
ORDER BY avg_monthly_pct_growth DESC


