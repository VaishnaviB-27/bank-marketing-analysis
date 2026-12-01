# Power BI dashboard

The dashboard is already built. It lives in the folder
`powerbi/bank-marketing-dashboard/` as an editable Power BI project
(`.pbip`). You only need to open it and point it at your CSV.

## Open it (10 minutes)

1. Copy the whole `bank-marketing-dashboard` folder to your laptop
   (keep the folder structure exactly as it is).
2. Put `bank-additional-full.csv` somewhere easy, e.g. Downloads.
3. Double-click `bank-marketing-dashboard.pbip`. It opens in Power BI Desktop.
4. Power BI will ask for the **CsvPath** parameter (or show a refresh error).
   Go to Home > Transform data > Edit Parameters, and paste the full path of
   your CSV, e.g. `C:\Users\YourName\Downloads\bank-additional-full.csv`.
5. If it asks about credentials: choose **Anonymous** > Connect.
6. Home > Refresh. Wait a few seconds.

## Checks that it loaded correctly

- Page 1 cards must read: Total Calls **41,188**, Subscribed **4,640**,
  Conversion Rate **11.27**.
- The month chart must show **mar** on top (50.55) and **may** at the bottom
  (6.43).
- Page 2: `contacted_before = yes` column must be near **63.8**, `no` near
  **9.3**.
- If any of these are wrong, the CSV did not load with semicolons - re-check
  step 4/5.

## Add slicers yourself (2 clicks each, do this - it is your practice)

On page 1: click the Slicer icon in Visualizations, drag `contact` into it.
Repeat for `age_band` and `education`. Click a value and watch the cards and
charts move. That interaction is worth showing in an interview.

## If the .pbip does not open at all

Rebuild manually (45-60 min):
1. Get Data > Text/CSV > pick the CSV, set **Delimiter = Semicolon**, Load.
2. Home > New measure: `Conversion Rate = AVERAGE(campaigns[subscribed]) * 100`
   after adding a custom column `subscribed = if [y] = "yes" then 1 else 0`
   in Power Query. Add custom columns `age_band` and `contacted_before` too
   (formulas in WALKTHROUGH.md glossary / the .bim file).
3. Page 1: 3 cards (count of rows, sum of subscribed, conversion rate),
   bar chart conversion by month, bar chart conversion by job.
4. Page 2: column chart by age_band, column chart by contacted_before,
   bars by education, contact, poutcome.
5. Verify with the checks above.

## Save

File > Save As > `bank-marketing-dashboard.pbix` once it opens, so you have a
single-file copy too. Optionally screenshot both pages for the GitHub README.
