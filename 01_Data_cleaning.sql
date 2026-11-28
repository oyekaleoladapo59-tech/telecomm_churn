#CHECK FOR NULL/BLANK VALUES IN TOTAL CHARGES

SELECT COUNT(*) AS Total_Customers
FROM telco_customer_raw;

SELECT COUNT(*) AS missing_Totalcharges
from telco_customer_raw
where TotalCharges is null or trim(TotalCharges)= '';

UPDATE telco_customer_raw
SET TotalCharges = '0'
WHERE TotalCharges IS NULL
   OR TRIM(TotalCharges) = '';

SELECT count(*) as missing_Totalcharges
FROM telco_customer_raw
WHERE TotalCharges IS NULL
   OR TRIM(TotalCharges) = '';
   

# CHECKING FOR DUPLICATES
SELECT customerID, COUNT(*) AS duplicate_count
FROM telco_customer_raw
GROUP BY customerID
HAVING COUNT(*) > 1;

# trim extra spaces and fixing data type
UPDATE telco_customer_raw
SET TotalCharges = TRIM(TotalCharges);

describe telco_customer_raw;

UPDATE telco_customer_raw
SET TotalCharges = TRIM(TotalCharges);

UPDATE telco_customer_raw
SET TotalCharges = '0'
where TotalCharges is null or TotalCharges = '';




alter table telco_customer_raw
modify column TotalCharges decimal (10,2);


describe telco_customer_raw;

select TotalCharges
from telco_customer_raw
limit 10;
#converting senior citizen value 0/1 to no/yes
SELECT DISTINCT SeniorCitizen
FROM telco_customer_raw;

ALTER TABLE telco_customer_raw
MODIFY COLUMN SeniorCitizen VARCHAR(3);

UPDATE telco_customer_raw
SET SeniorCitizen = CASE WHEN SeniorCitizen = '0' THEN 'No' WHEN SeniorCitizen = '1' THEN 'Yes'
    end;

SELECT DISTINCT SeniorCitizen
FROM telco_customer_raw;

# creating a tenure group column

ALTER TABLE telco_customer_raw
ADD COLUMN TenureGroup VARCHAR(15);

UPDATE telco_customer_raw
SET TenureGroup = CASE WHEN tenure BETWEEN 0 AND 12 THEN 'Short'
WHEN tenure BETWEEN 13 AND 24 THEN 'Intermediate'
WHEN tenure >= 25 THEN 'Long'
END;

SELECT tenure, TenureGroup
FROM telco_customer_raw;

# Renaming contract values

SELECT DISTINCT Contract
FROM telco_customer_raw;

UPDATE telco_customer_raw
SET Contract = CASE WHEN Contract = 'Month-to-month' THEN 'Monthly'
WHEN Contract = 'One year' THEN 'Annually'
WHEN Contract = 'Two year' THEN 'Biennially'
ELSE Contract
END;

SELECT DISTINCT Contract
FROM telco_customer_raw;

