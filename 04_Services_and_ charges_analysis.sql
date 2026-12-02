# service Analysis

# Churn by PhoneService
SELECT PhoneService, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY PhoneService, Churn
ORDER BY PhoneService, Churn;

# Churn by InternetService
SELECT InternetService, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;

# Churn by Onlinesecurity
SELECT OnlineSecurity, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY OnlineSecurity, Churn
ORDER BY OnlineSecurity, Churn;

# Churn by TechSupport
SELECT TechSupport, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY TechSupport, Churn
ORDER BY TechSupport, Churn;

# Churn by StreamingTV
SELECT StreamingTV, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY StreamingTV, Churn
ORDER BY StreamingTV, Churn;

# Churn by StramingMovies
SELECT StreamingMovies, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY StreamingMovies, Churn
ORDER BY StreamingMovies, Churn;

# Average Monthly Charges Analysis

SELECT Churn, ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charges
FROM telco_customer_raw
GROUP BY Churn
ORDER BY Churn;
