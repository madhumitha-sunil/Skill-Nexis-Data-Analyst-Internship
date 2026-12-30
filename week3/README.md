# Week 3: Python & Data Wrangling

Cleaning a 32-row workout dataset (Duration, Date, Pulse, Maxpulse, Calories) with Pandas. The full code is in the notebook linked below.

## Original data
- Source file: `data week 3.csv`
- Shape: 32 rows × 5 columns
- Missing values: 1 blank Date (row 22), 2 blank Calories values
- Date issues: dates were wrapped in quote marks, and one was written without slashes (`20201226`)

## Exploring the raw data
The first date conversion left two values empty: the blank in row 22, and `20201226`, which doesn't use slashes. A second date format was added to handle the second one.

Before the cleaning rules were set, the raw values were checked for anything unusual. Most sessions last 30 to 60 minutes, and one lasts 450.

## Data quality checks (raw data, not changed)
- **Long session:** 2020-12-08 has a Duration of 450 minutes. Every other session lasts 30 to 60 minutes.
- **Pulse above Maxpulse:** 2020-12-23 has Pulse 130 and Maxpulse 101.
- **Duplicate date:** 2020-12-12 appears twice, in rows 11 and 12, with identical values.

These are flagged in the data quality section. The column definitions for Pulse and Maxpulse were not provided, so the Pulse comparison is based on the usual meaning of these columns and was not verified against the source.

## Cleaning steps
1. **Dates:** Removed the quote marks and converted the column to `datetime`. Dates in the `YYYY/MM/DD` format were parsed first, and the remaining `YYYYMMDD` values were parsed with a second format.
2. **Missing date:** The blank date in row 22 was filled with **2020-12-22**, the day between its neighbours (2020-12-21 in row 21 and 2020-12-23 in row 23). Before filling it, the gap across that row was hidden, since the blank value produced `NaT` and pandas skipped the gaps on both sides. After filling it, every gap between consecutive dates is one day, except the 0-day gap from the duplicate 2020-12-12.
3. **Duplicates:** Removed one exact duplicate row (2020-12-12). Rows 11 and 12 were identical in every column, so one copy was kept.
4. **Missing calories:** The two blank values were filled with the median of the cleaned data, **300.0**. The median was first calculated before the duplicate was removed, which gave 291.2. Removing the duplicate first gave 300.0, so the duplicate removal was moved before the calorie fill.
5. **Filtering:** Kept rows where Duration and Pulse are greater than 0. This removed no rows and does not catch the issues listed under Data quality.

## New columns
- `Calories_per_min`: Calories divided by Duration, rounded to 2 decimals
- `Pulse_range`: Maxpulse minus Pulse
- `High_intensity`: True if Maxpulse is
