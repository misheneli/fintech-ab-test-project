# Experiment summary

The synthetic experiment compares a 30-day subscription trial with an immediate paywall. Use the [analysis notebook](../notebooks/Fintech_ABTest_Analysis.ipynb) to regenerate the results from the seeded cohort.

| Metric | Definition |
|---|---|
| Paid conversion | Share of assigned users with at least one successful payment within six months. |
| Six-month LTV | Successful subscription payments plus trading commissions per assigned user. |
| Deposit segment | Users who made their first deposit in the 30 days following registration. |

Welch's test and a bootstrap interval compare mean LTV between assigned groups. Age and deposit groups are descriptive. The dataset is simulated for portfolio practice.
