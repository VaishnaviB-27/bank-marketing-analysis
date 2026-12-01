# Bank Marketing Campaign Analysis

Which customers say yes to a term deposit, and who should the bank call first?

Analysed 41,188 phone-call records from a Portuguese bank's direct marketing
campaigns (2008-2010, UCI Machine Learning Repository) using MySQL, Python and
Power BI.

## Key findings

- Overall conversion rate is **11.27%** (4,640 yes out of 41,188 calls).
- **Contact channel matters:** calls to a cellular number convert at 14.74%,
  landline/telephone at 5.23%.
- **Month matters:** March (50.6%), December (48.9%), September (44.9%) and
  October (43.9%) convert far above May (6.4%), even though May has the most
  calls (13,769).
- **Students (31.4%) and retired customers (25.2%)** convert best;
  blue-collar customers convert at only 6.9%.
- **Past behaviour is the strongest signal:** customers already contacted in a
  previous campaign have about **4.3x higher odds** of subscribing (logistic
  regression odds ratio 4.27), and 65.1% of previous campaign successes
  subscribed again.
- A logistic regression model that only uses information available **before**
  the call reaches **AUC 0.80**. Adding call duration pushes AUC to 0.94, but
  duration is only known after the call ends, so including it would be target
  leakage (the dataset documentation says so too).

## Tools

- **MySQL** - data loading, cleaning checks, segment conversion rates (8 queries)
- **Python** - pandas, scipy (chi-square tests), scikit-learn + statsmodels
  (logistic regression, AUC, odds ratios)
- **Power BI** - two-page dashboard with KPI cards and slicers

## Repo layout

```
sql/01_setup.sql       create database + table, load the CSV
sql/02_analysis.sql    8 analysis queries (with expected results in comments)
python/analysis.py     full Python analysis, prints every number used here
powerbi/bank-marketing-dashboard/   ready-built Power BI project (.pbip) - open and refresh
powerbi/BUILD_STEPS.md how to open the dashboard + manual rebuild fallback
DATA_NOTES.md          data source, licence, and every cleaning decision
```

## Data source

Moro, S., Rita, P., & Cortez, P. (2014). Bank Marketing [Dataset].
UCI Machine Learning Repository. https://doi.org/10.24432/C5K306
File used: `bank-additional-full.csv` (41,188 rows, 20 input variables).
The raw CSV is not stored in this repo; see DATA_NOTES.md for the download link.
