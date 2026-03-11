# Data Preparation Notes

## Source Files
- Zillow ZHVI city level CSV - wide format, dates as columns
- Zillow forecast CSV - wide format, zip code level

## Transformation Process
Both files required unpivoting from wide to long format before loading into BigQuery

Used Google Apps Script in Google Sheets to:
1. Filter to Irvine rows only
2. Loop through each date column
3. Write one row per region per date to a new sheet
4. Export as CSV for BigQuery upload

## Metadata count
- Home values file: 8 metadata columns before dates
- Forecast file: 10 metadata columns before dates
