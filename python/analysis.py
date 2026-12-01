# Bank Marketing Campaign Analysis
# Dataset: UCI Bank Marketing - bank-additional-full.csv (41,188 rows)
# Install once: pip install pandas scipy scikit-learn statsmodels

import numpy as np
import pandas as pd
from scipy import stats
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import train_test_split
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
import statsmodels.api as sm

# 1. Load the data (separator is a semicolon)
df = pd.read_csv("bank-additional-full.csv", sep=";")
print("Rows:", len(df))
print("Subscribed (yes):", (df["y"] == "yes").sum())
print("Conversion rate:", round((df["y"] == "yes").mean() * 100, 2), "%")

# 2. Quick cleaning checks (see DATA_NOTES.md for why)
print("\n'unknown' values per column:")
for col in ["job", "marital", "education", "default", "housing", "loan"]:
    print(" ", col, (df[col] == "unknown").sum())
print("pdays = 999 (never contacted before):", (df["pdays"] == 999).sum())
print("calls with duration = 0 that said yes:",
      ((df["duration"] == 0) & (df["y"] == "yes")).sum())

# 3. Conversion rate by segment (matches the SQL queries)
for col in ["job", "education", "month", "contact", "poutcome"]:
    table = df.groupby(col)["y"].agg(calls="count",
                                     yes=lambda s: (s == "yes").sum())
    table["conversion_pct"] = (table["yes"] / table["calls"] * 100).round(2)
    print("\nBy", col)
    print(table.sort_values("conversion_pct", ascending=False))

# 4. Chi-square tests: is each column related to the answer, or is it chance?
print("\nChi-square tests (column vs subscribed y/n):")
for col in ["job", "marital", "education", "default", "housing", "loan",
            "contact", "month", "day_of_week", "poutcome"]:
    chi2, p, dof, _ = stats.chi2_contingency(pd.crosstab(df[col], df["y"]))
    print(f"  {col:12s} chi2={chi2:8.1f}  p-value={p:.3g}")

# 5. Logistic regression WITHOUT duration (duration = leakage, see DATA_NOTES.md)
y = (df["y"] == "yes").astype(int)
X = pd.get_dummies(df.drop(columns=["y", "duration"]), drop_first=True, dtype=float)
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=42, stratify=y)
model = make_pipeline(StandardScaler(),
                      LogisticRegression(max_iter=2000, class_weight="balanced"))
model.fit(X_train, y_train)
print("\nAUC without duration:", round(roc_auc_score(
    y_test, model.predict_proba(X_test)[:, 1]), 3))
print("Accuracy if we always guessed 'no':", round((y_test == 0).mean(), 3))

# Benchmark WITH duration, only to show the leakage
Xw = pd.get_dummies(df.drop(columns=["y"]), drop_first=True, dtype=float)
Xw_train, Xw_test, yw_train, yw_test = train_test_split(
    Xw, y, test_size=0.25, random_state=42, stratify=y)
bench = make_pipeline(StandardScaler(), LogisticRegression(max_iter=2000))
bench.fit(Xw_train, yw_train)
print("AUC with duration (leakage, benchmark only):", round(roc_auc_score(
    yw_test, bench.predict_proba(Xw_test)[:, 1]), 3))

# 6. Odds ratios: how much does each factor multiply the odds of a yes?
d = df.copy()
d["y_bin"] = (d["y"] == "yes").astype(int)
d["contacted_before"] = (d["pdays"] != 999).astype(int)
d["poutcome_success"] = (d["poutcome"] == "success").astype(int)
d["contact_cellular"] = (d["contact"] == "cellular").astype(int)
d["student"] = (d["job"] == "student").astype(int)
d["retired"] = (d["job"] == "retired").astype(int)
d["university"] = (d["education"] == "university.degree").astype(int)
features = ["age", "campaign", "previous", "contacted_before",
            "poutcome_success", "contact_cellular", "student", "retired",
            "university", "emp.var.rate", "cons.conf.idx", "euribor3m"]
fit = sm.Logit(d["y_bin"], sm.add_constant(d[features].astype(float))).fit(disp=0)
odds = pd.DataFrame({"odds_ratio": np.exp(fit.params).round(3),
                     "p_value": fit.pvalues.round(4)})
print("\nOdds ratios:")
print(odds)
