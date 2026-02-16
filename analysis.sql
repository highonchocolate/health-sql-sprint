.mode csv
.headers on

DROP TABLE IF EXISTS pima_diabetes;
DROP TABLE IF EXISTS breast_cancer;

CREATE TABLE "pima_diabetes"(
"pregnancies" REAL, "glucose" REAL, "blood_pressure" REAL, "skin_thickness" REAL,
 "insulin" REAL, "bmi" REAL, "diabetes_pedigree_function" REAL, "age" REAL,
 "outcome" INTEGER);
CREATE TABLE "breast_cancer"(
"class" INTEGER, "age" INTEGER, "menopause" INTEGER, "tumor_size" INTEGER,
 "inv_nodes" INTEGER,"node_caps" INTEGER , "deg_malig" INTEGER, "breast" INTEGER,
 "breast_quad" INTEGER, "irradiat" INTEGER);

.import pima_diabetes.csv pima_diabetes
.import breast_cancer.csv breast_cancer
SELECT outcome, COUNT(*) AS n FROM pima_diabetes GROUP BY outcome;
SELECT outcome, ROUND(AVG(glucose),1) AS avg_glucose, ROUND(AVG(bmi),1) AS avg_bmi, ROUND(AVG(age),1) AS avg_age FROM pima_diabetes GROUP BY outcome;
SELECT class, COUNT(*) AS n FROM breast_cancer GROUP BY class;
SELECT CASE WHEN glucose < 100 THEN "<100" WHEN glucose <126 THEN "100-125" ELSE ">=126" END AS glucose_band, outcome, COUNT(*)  AS n FROM pima_diabetes GROUP BY glucose_band, outcome ORDER BY glucose_band, outcome;
SELECT CASE WHEN bmi <18.5 THEN "under" WHEN bmi < 25 THEN "normal" WHEN bmi <30 THEN "over" ELSE "obese" END AS bmi_band, outcome, COUNT(*) AS n FROM pima_diabetes GROUP BY bmi_band, outcome ORDER BY bmi_band, outcome;
SELECT SUM(glucose=0) AS glucose_zeros, SUM(blood_pressure=0) AS bp_zeros, SUM(skin_thickness=0) AS skin_zeros, SUM(insulin=0) AS insulin_zeros, SUM(bmi=0) AS bmi_zeros FROM pima_diabetes;
DROP VIEW IF EXISTS pima_diabetes_clean;
CREATE VIEW pima_diabetes_clean AS SELECT* FROM pima_diabetes WHERE glucose>0 AND blood_pressure>0 AND bmi>0;
SELECT 'raw' AS dataset, outcome, COUNT(*) AS n FROM pima_diabetes GROUP BY outcome UNION ALL SELECT 'clean' AS dataset, outcome, COUNT(*) AS n FROM pima_diabetes_clean GROUP BY outcome;
DROP VIEW IF EXISTS pima_risk;
CREATE VIEW pima_risk AS SELECT *,  (CASE WHEN glucose>=126 THEN 1 ELSE 0 END) + (CASE WHEN bmi>=30 THEN 1 ELSE 0 END) + (CASE WHEN age>=35 THEN 1 ELSE 0 END) AS risk_score FROM pima_diabetes_clean;
SELECT risk_score, COUNT(*) AS n, SUM(outcome) AS positives, ROUND(1.0*SUM(outcome)/COUNT(*),3) AS positive_rate FROM pima_risk GROUP BY risk_score ORDER BY risk_score;


