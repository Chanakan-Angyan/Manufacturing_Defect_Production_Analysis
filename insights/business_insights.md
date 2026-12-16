# Business Insights & Recommendations

## Objective
Identify which production factors are associated with high defect status
in a manufacturing process (3,240 records, 16 features).

## Key Findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | Maintenance hours show a clear threshold at 11 hrs/week | High-defect rate: 95.6% (>=11 hrs) vs 69.9% (<11 hrs); the jump occurs between 10 hrs (61.4%) and 11 hrs (91.4%) |
| 2 | Production volume matters mainly when maintenance is low | With <11 hrs: 61.8% (low volume) to 79.3% (high volume). With >=11 hrs: stays at ~95% |
| 3 | Quality score is lower in high-defect records | 79.1 vs 85.4 |
| 4 | Supplier quality, delivery delay, downtime, and energy show almost no relationship | Differences under 1-4%, correlations near 0 |

## Recommendations
1. **Investigate root causes on machines above 11 maintenance hours per week.**
   Treat high maintenance as an early-warning signal and review whether repairs are reactive.
2. **Monitor quality during high-volume runs on lightly maintained machines.**
   This is the only group where volume visibly raises defects.
3. **Deprioritize supplier and delivery improvements for defect reduction.**
   The data shows little link to defects.
4. **Collect better data.** Add machine ID, date, shift, and defect type to
   enable root-cause and time-series analysis.

## Limitations
- Target is imbalanced (84% High defect).
- All correlations are weak (|r| <= 0.30).
- DefectStatus is not fully determined by DefectRate.
- Findings are associations, not causal effects. High maintenance hours may
  result from machine problems rather than cause defects.
- The dataset appears synthetic (uniform distributions), so conclusions are
  illustrative.