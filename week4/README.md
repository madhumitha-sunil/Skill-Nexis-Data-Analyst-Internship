# Week 4: Data Cleaning, Analysis, and Dashboard

Cleaning, analysing, and visualising a 700-row sales dataset (Sep 2013 to Dec 2014) with Python and Power BI. The cleaning code is in the notebook linked below, and the dashboard file is in this folder.

## Dataset
- Source file: `Sample_data_week_4.csv`
- Shape: 700 rows × 16 columns
- Columns: Segment, Country, Product, Discount Band, Units Sold, Manufacturing Price, Sale Price, Gross Sales, Discounts, Sales, COGS, Profit, Date, Month Number, Month Name, Year

## Cleaning steps
1. **Column names:** Removed the leading space from ` Sales`.
2. **Discount Band:** 53 values were blank. All of these rows have zero discounts, so they were filled with "None".
3. **Dates:** Converted from text (e.g. `1-Dec-14`) to a real date column.
4. **Duplicates:** Checked for exact duplicate rows. None were found, so no rows were removed.
5. **Arithmetic checks:** Confirmed that Gross Sales = Units Sold × Sale Price, Sales = Gross Sales − Discounts, and Profit = Sales − COGS. All 700 rows pass.

Result: 700 rows × 16 columns, no missing values. This is the file in `cleaned week 4.csv`.

## Data limitations
- **Units Sold:** 36 rows have fractional values (e.g. 742.5). This is unusual for unit counts, so the source should be checked.
- **Cost basis:** COGS per unit does not match Manufacturing Price. The cost basis is unclear, so the per-product price-gap analysis was not used for recommendations.
- **2013 period:** Data for 2013 covers only September to December, so year-on-year growth is not a fair comparison.

## Findings
- **Total sales:** $118.73M. **Total profit:** $16.89M.
- **Enterprise is the only loss-making segment:** −$0.61M profit, −2.9% margin, on $19.6M sales.
- **Discounts are not the cause:** average discount is about 7% in every segment.
- **Cost is the main driver:** Enterprise sells at $125 per unit against a cost of $120 per unit. After discount, the loss is about $3.63 per unit.
- **Price options (estimates):** a price increase of about 3.1% breaks even, and about 14.5% gives a 10% margin. Customer response to a price increase is unknown.
- **Products:** every product has a positive overall margin, between 12.6% and 14.8%. The Enterprise loss is spread across products and countries, not caused by one product.

## Dashboard
File: `Skill_Nexis_Week_4_Dashboard.pbix`. Screenshot: `dashboard screenshot.png`.

- Sales card (118.73M)
- Monthly sales and profit line chart (Sep 2013 to Dec 2014)
- Profit by segment chart
- Profit margin % by product table
- Profit by segment table
- Slicers for Year, Segment, and Country

The dashboard calculates three extra fields that are not stored in the CSV: Discount % (Discounts ÷ Gross Sales), COGS per unit (COGS ÷ Units Sold), and Sale price per unit (Gross Sales ÷ Units Sold). Profit Margin % is a measure: Profit ÷ Sales × 100.

## Files
- [Notebook](Skill_Nexis_Week_4_Cleaning.ipynb): cleaning and analysis code
- [Cleaned data](cleaned%20week%204.csv): the cleaned dataset (700 rows × 16 columns)
- [Dashboard](Skill_Nexis_Week_4_Dashboard.pbix): Power BI file (download to open)
- [Dashboard screenshot](dashboard%20screenshot.png): preview of the dashboard
