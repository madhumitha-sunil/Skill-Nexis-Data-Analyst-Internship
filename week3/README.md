# Week 3: Python & Data Wrangling

Cleaning a workout dataset (Duration, Date, Pulse, Maxpulse, Calories) with Pandas.

## Original data
- Source file: `data week 3.csv`
- Shape: 32 rows × 5 columns
- Missing values: 1 blank Date (row 22), 2 blank Calories values
- Date issues: dates were wrapped in quote marks, and one was written without slashes (`20201226`)

## Cleaning steps
1. **Dates:** Removed the quote marks and converted the column to `datetime`. Dates in the `YYYY/MM/DD` format were parsed first, and any remaining `YYYYMMDD` values were parsed with a second format so they weren't lost.
2. **Missing date:** The blank date in row 22 was filled with **2020-12-22**. It sits between its neighbours, 2020-12-21 (row 21) and 2020-12-23 (row 23), and the dates before and after it follow a one-day sequence.
3. **Missing calories:** The two blank values were filled with the median of the available values, **300.0**.
4. **Duplicates:** Removed one exact duplicate row (2020-12-12). Rows 11 and 12 were identical in every column, so one copy was kept.
5. **Filtering:** Kept rows where Duration and Pulse are greater than 0. This removed no rows and does not catch the issues listed under Data quality.

## New columns
- `Calories_per_min`: Calories divided by Duration, rounded to 2 decimals
- `Pulse_range`: Maxpulse minus Pulse
- `High_intensity`: True if Maxpulse is 150 or above, otherwise False

## Final result
- Shape: 31 rows × 8 columns
- Missing values: 0 in every column

## Data quality issues (flagged, not changed)
- **2020-12-08 (Duration = 450):** Every other session lasts 30 to 60 minutes, so this is likely a typo for 45. The value was left unchanged, which lowers this row's Calories_per_min to 0.56.
- **2020-12-23 (Pulse > Maxpulse):** Pulse is 130 and Maxpulse is 101. A negative Pulse_range of -29 is not possible, so the values may be swapped or mistyped. Left unchanged.

These should be checked against the original source file before the data is used for analysis.

## Files
- [Notebook](Skill_Nexis_Intern_Module_week_3.ipynb): full Python code
- [Cleaned data](cleaned%20week%203.csv): the cleaned dataset (31 rows × 8 columns)
