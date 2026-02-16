# Health SQL Sprint (SQLite)
> 
> Two small health datasets loaded from the jbrownlee/Datasets repo and analysed using SQLite.
> 
> ##Datasets 
> - Pima Indians Diabetes (binary outcome)
> - Breast Cancer (Wisconsin/original; multi class codes)
> 
> ## Key Findings (Pima)
> - Outcome Balance: 500 negative vs 268 Positive
> - Positive cases show higher averages : glucose (~141 vs 110), BMI (~35 vs 30), age (~37 vs 31).
> Mssingness warning: several fields use 0 as "missing" (e.g., insulin has many zeros).
> 
> ### Simple Risk Score (Rule-based)
> - Risk score = (Glucose>=126) + (BMI>=30) + (age>=35)
> 
> Observed Diabetes positive rate by score:
> - 0->7.3%
> - 1->22.2%
> - 2->46.4%
> - 3->76.4%
> 
> ##Reproduce
> ```bash
> sqlite3 -header -column health.db < analysis.sql
