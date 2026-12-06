# FinTech A/B Test

A portfolio simulation of a 30-day trial for a paid subscription. It compares an immediate paywall with a free trial in a synthetic cohort of 8,000 users. The analysis measures paid conversion and six-month revenue per assigned user.

## What the project does

- Generates users, subscription payments and trades with a fixed seed.
- Counts successful payments and trading commissions inside each user's six-month observation window. Users without revenue stay in the denominator.
- Compares mean revenue with Welch's test and a bootstrap interval. A separate breakdown shows LTV by age and deposit status.

Segment differences describe the simulated users. A rollout policy based on deposits would need a separate randomized experiment.

With the default seed, paid conversion was **1.69%** in control and **2.92%** in treatment. Mean six-month revenue was **$75.74** and **$75.48**, respectively. The bootstrap 95% interval for treatment minus control was **[$−1.48, $0.92]**.

## Start here

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python generate_data.py
jupyter notebook notebooks/Fintech_ABTest_Analysis.ipynb
```

Run the notebook top to bottom for results and charts. Generated CSVs appear in `data/`.

## SQL

Import the three CSVs into PostgreSQL as `users`, `subscriptions` and `trades`. Use date columns for the event and registration dates and a numeric column for `commission_usd`. Run these files in the same database session.

1. [Baseline group checks](sql/1_aa_test_check.sql)
2. [Six-month LTV and conversion](sql/2_ltv_calculation.sql)
3. [Descriptive segment analysis](sql/3_additional_analysis.sql)

The SQL aggregates payments and trades independently before joining on user ID. This keeps users with multiple transactions from being counted more than once in either revenue stream.
