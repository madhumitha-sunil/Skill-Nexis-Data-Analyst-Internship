# Week 3: Python & Data Wrangling

Cleaning a 32-row workout dataset (Duration, Date, Pulse, Maxpulse, Calories) with Pandas.

## Original data
- Shape: 32 rows × 5 columns
- Missing values: 1 blank Date (row 22), 2 blank Calories values
- Date issues: dates were wrapped in quote marks, and one was written without slashes (`20201226`)
- Source file: `data week 3.csv`
  
## Cleaning steps
1. **Dates:** Removed the quote marks and converted the column to `datetime`. Dates in the `YYYY/MM/DD` format were parsed first, and any remaining `YYYYMMDD` values were parsed with a second format so they weren't lost.
2. **Missing date:** The blank date in row 22 was filled with **2020-12-22**. It sits between its neighbours, 2020-12-21 (row 21) and 2020-12-23 (row 23), and the dates before and after it follow a one-day sequence.
3. **Missing calories:** The two blank values were filled with the median of the available values, **300.0**.

## Data checks
- **Duplicate date:** Rows 11 and 12 both have the date 2020-12-12. Both rows were left unchanged, since the original file records two sessions that day. This should be checked against the source data.

## New columns
- `Calories_per_min`: Calories divided by Duration, rounded to 2 decimals
- `Pulse_range`: Maxpulse minus Pulse
- `High_intensity`: True if Maxpulse is 150 or above, otherwise False

## Final result
- Shape: 32 rows × 8 columns
- Missing values: 0 in every column

## Files
- [Notebook](Skill_Nexis_Intern_Module_week_3.ipynb): full Python code
- [Cleaned data](cleaned%20week%203.csv): the cleaned dataset (32 rows × 8 columns)
