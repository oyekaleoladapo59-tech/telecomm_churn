# demographic analysis

# Churn by Gender
SELECT Gender,Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Gender, Churn
ORDER BY Gender, Churn;

# churn by SeniorCitizen
SELECT SeniorCitizen, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;

#Churn by Partner
SELECT Partner, Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Partner, Churn
ORDER BY Partner, Churn;

#Churn by dependents
SELECT Dependents, Churn,COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Dependents, Churn
ORDER BY Dependents, Churn;

