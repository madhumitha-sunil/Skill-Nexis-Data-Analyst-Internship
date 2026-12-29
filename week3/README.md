# Week 3: Python & Data Wrangling

Cleaning a 32-row workout dataset (Duration, Date, Pulse, Maxpulse, Calories) with Pandas.

## Original data
- Shape: 32 rows × 5 columns
- Missing values: 1 blank Date (row 22), 2 blank Calories values

## Cleaning steps
1. **Dates:** Removed the quote marks around each date and converted the column to `datetime`. One date was written without slashes (`20201226`), so it was parsed with a second format (`%Y%m%d`) so it wasn't lost.
2. **Missing dates:** The blank date row was dropped, since no date can be assumed for it. This leaves 31 rows.
3. **Missing calories:** The two blank values were filled with the median of the available values, **300.0**.
4. **Filtering:** Kept only rows where Duration and Pulse are greater than 0. No rows were removed by this step.

## New columns
- `Calories_per_min`: Calories divided by Duration, rounded to 2 decimals
- `Pulse_range`: Maxpulse minus Pulse
- `High_intensity`: True if Maxpulse is 150 or above, otherwise False

## Final result
- Shape: 31 rows × 8 columns
- Missing values: 0 in every column

## Files
- [Notebook](week3_cleaning.ipynb): full Python code
- [Cleaned data](cleaned.csv): the cleaned dataset
