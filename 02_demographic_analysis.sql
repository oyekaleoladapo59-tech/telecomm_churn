# demographic analysis

SELECT Gender,Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Gender, Churn
ORDER BY Gender, Churn;

SELECT SeniorCitizen, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;

SELECT Partner, Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Partner, Churn
ORDER BY Partner, Churn;

SELECT Dependents, Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Dependents, Churn
ORDER BY Dependents, Churn;

