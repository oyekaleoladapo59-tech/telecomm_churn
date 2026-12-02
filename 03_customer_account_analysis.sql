# Customer account analysis

# Churn by TenureGroup
SELECT TenureGroup, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY TenureGroup, Churn
ORDER BY TenureGroup, Churn;

# Churn by Contract
SELECT Contract, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

# Churn by PaperlessBilling
SELECT PaperlessBilling, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY PaperlessBilling, Churn
ORDER BY PaperlessBilling, Churn;

# Churn by PaymentMethod
SELECT PaymentMethod, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod, Churn;
