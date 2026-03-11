-- Combine historical Irvine home values with zip code forecasts
-- Union stacking two result sets vertically

SELECT 
  'Historical' AS data_type,
  CAST(Date AS DATE) AS date,
  'Irvine' AS region,
  CAST(HomeValue AS FLOAT64) AS value
FROM project-b19ee107-f1f3-4054-940.irvine_real_estate.home_values

UNION ALL

SELECT 
  'Forecast' AS data_type,
  CAST(Date AS DATE) AS date, 
  City AS region,
  CAST(Forecast AS FLOAT64) AS value
FROM project-b19ee107-f1f3-4054-940.irvine_real_estate.irvine_zip_forecast

ORDER BY date
