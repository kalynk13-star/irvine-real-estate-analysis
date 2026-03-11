# Irvine Real Estate: History & Forecast (2000-2026)

## Live Dashboard
[View on Looker Studio]([url](https://lookerstudio.google.com/reporting/77ccd1b3-eaba-4fab-b994-465851ed33ed))

## Business Questions
- How have Irvine home values trended historically since 2000?
- Does the Irvine market show meaningful seasonal patterns?
- Which Irvine zip codes are projected to appreciate most?

## Key Findings
- Irvine median home values have appreciated +390% since 2000 from $310K median value to $1.5M
- Peak single year MoM median growth was 32% in 2004; worst was -17% in 2008
- Minimal seasonality overall - March shows a +3.33% median bounce, April a -1.78% correction; otherwise flat year round
- Zip code 92603 (Turtle Rock, Turtle Ridge, Quail Hill) projects highest average monthly appreciation at 0.87% over the next 3 months per Zillow forecast data

## Methodology
- Zillow city-level home value data unpivoted from wide to long format using Google Apps Script before loading to BigQuery
- Median used throughout instead of average to reduce impact of outliers on trend analysis
- Average and median compared explicitly - diverge most significantly in 2023 where average showed 4.57%growth but median showed only 0.96%
- Forecast data represents Zillow's projected percentage change - not absolute values
- Zip code forecast analysis directional only due to limited 203 month forecast window per zip code

## Tools
BigQuery SQL, Google Apps Script, Looker Studio, Google Sheets

## Data Sources
- Zillow Home Value Index - city level, 2000-2026
- Zillow Home Value Forecast - zip code level, 2026

## Skills Demonstrated
- SQL: CTEs, window functions, UNION ALL, JOINs, LAG, PERCENTILE_CONT, date functions, CASE WHEN
- Data transformation: wide to long format unpivoting via Apps Script
- Statistical thinking: median vs average analysis, outlier identification, sample size evaluation
- Data visualization: dual axis combo charts, scorecards, Looker Studio dashboard design
