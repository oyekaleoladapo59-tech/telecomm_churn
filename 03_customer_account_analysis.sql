# Customer account analysis

SELECT TenureGroup, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY TenureGroup, Churn
ORDER BY TenureGroup, Churn;

SELECT Contract, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

SELECT PaperlessBilling, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY PaperlessBilling, Churn
ORDER BY PaperlessBilling, Churn;

SELECT PaymentMethod, Churn, COUNT(*) AS Customer_Count
FROM telco_customer_raw
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod, Churn;
