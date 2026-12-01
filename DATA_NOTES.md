# Data notes

## Source

- Dataset: Bank Marketing, UCI Machine Learning Repository, dataset id 222.
- Page: https://archive.ics.uci.edu/dataset/222/bank+marketing
- DOI: https://doi.org/10.24432/C5K306
- File used: `bank-additional-full.csv` inside `bank-additional.zip`
  (41,188 rows, one per phone call, ordered by date, May 2008 to November 2010).

## Licence / permission

The dataset is publicly available for research use. UCI asks users to cite:

> Moro, S., Cortez, P., & Rita, P. (2014). A Data-Driven Approach to Predict
> the Success of Bank Telemarketing. Decision Support Systems.
> http://dx.doi.org/10.1016/j.dss.2014.03.001

That citation is in the README. Do not sell the data or claim it as your own.

## To get the file

1. Open https://archive.ics.uci.edu/dataset/222/bank+marketing
2. Download the dataset zip.
3. Unzip it, then unzip `bank-additional.zip` inside it.
4. Use `bank-additional-full.csv`.

## Cleaning decisions (all checked, no rows deleted)

1. **No real missing values.** But 6 columns use the text `"unknown"`:
   - default: 8,597 rows (20.9%)
   - education: 1,731
   - housing: 990, loan: 990
   - job: 330, marital: 80
   Decision: keep `"unknown"` as its own category. Deleting ~21% of rows
   because of `default` would damage the dataset, and "unknown" behaves
   differently from yes/no, so it carries information.

2. **pdays = 999** means "this customer was never contacted before"
   (39,673 rows = 96.3%). It is a code, not a real number of days.
   Decision: for modelling, converted it to a flag
   `contacted_before` (1 if pdays != 999, else 0). Never use 999 as a number.

3. **duration (last call length in seconds) = target leakage.**
   The dataset's own documentation says duration is only known after the call
   ends, when the answer y is already known, and it should be discarded for a
   realistic predictive model. Proof from the data: all 4 calls with
   duration = 0 ended in "no".
   Decision: excluded from the model. Shown only as a benchmark
   (AUC 0.80 without it vs 0.94 with it = the leakage is real).

4. **Class imbalance.** 88.73% no, 11.27% yes.
   A model that always says "no" is 88.7% accurate and useless.
   Decision: judged the model by AUC (0.80), not accuracy, and used
   class_weight="balanced" in logistic regression.
