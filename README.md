# Telco-Customer-Churn-Dataset-Focused-Customer-Retention-Program
USING MySQL FOR ALL DATA CLEANING AND ANALYSIS, WHILE MICROSOFT EXCEL WILL BE USED EXCLUSIVELY FOR VISUALIZATION AND DASHBOARD PRESENTATION 

<img width="800" height="400" alt="{D36CFD3F-E1FB-4FD9-923B-D54EA62C1C7C}" src="https://github.com/user-attachments/assets/ea55d924-76e2-4142-9568-7111a9904c47" />

## INTRODUCTION

The Telco Customer Churn dataset contains information on 7,043 customers of a telecommunications company, covering 21 attributes relating to customer demographics, account information, subscribed services and billing details. These attributes include CustomerID, Gender, SeniorCitizen, Partner, Dependents, Tenure, PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract, PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges and Churn.

The dataset provides information about customers who have either discontinued or continued using the company's services. It offers an opportunity to examine customer behaviour, identify patterns associated with customer attrition and understand the factors that may influence customers' decisions to leave or remain with the company.

This project uses MySQL for data cleaning, transformation and analysis, while Microsoft Excel is used for data visualization through PivotTables, PivotCharts and an interactive dashboard. The ultimate goal is to generate meaningful insights and provide data-driven recommendations to support effective customer retention strategies.

## PROJECT OBJECTIVE

To analyse the Telco Customer Churn dataset using MySQL to identify patterns and factors associated with customers who are retained or tend to leave across different customer segments, account characteristics and subscribed services, using Churn as the target variable. The analysis also aims to generate actionable insights and recommend effective strategies for improving customer retention.

## DATASET SOURCE
The dataset used for this project is a CSV (Comma-Separated Values) file containing 7,043 rows and 21 columns. It provides customer-related information covering demographics, account details, subscribed services, billing information and churn status.

The dataset was obtained from Kaggle and downloaded from the following source:
https://www.kaggle.com/datasets/blastchar/telco-customer-churn

## TOOLS AND TECHNOLOGIES

MySQL Workbench: Used for database creation, data importation, data cleaning, data transformation and customer churn analysis using SQL.

Microsoft Excel: Used for creating PivotTables, PivotCharts and a one-page dashboard to visualize the results obtained from the SQL analysis.

GitHub: Used for project documentation, version control and hosting the project files.

## DATA CLEANING (SQL)

Data cleaning was performed using MySQL Workbench to improve the quality, consistency and reliability of the Telco Customer Churn dataset before conducting further analysis. The process involved identifying missing values, checking duplicate customer records, removing unnecessary spaces, correcting data types and transforming selected columns to improve data consistency and support meaningful analysis.

# Checking and Handling NULL/Blank Values

To identify missing values in the dataset and handle the 11 blank entries found in the TotalCharges column.

1.  Identifying Missing Values

The following SQL query was used to identify NULL and blank values in the TotalCharges column.

<img width="511" height="141" alt="{B8722666-4746-425B-B462-37DCC7FF91EA}" src="https://github.com/user-attachments/assets/68d5d090-1fc9-4bfd-bee0-83bc27773710" />

2. Handling Missing Values

The 11 blank values were replaced with 0.

<img width="593" height="94" alt="{418A2465-A54F-4C24-BE7C-EE349E337EB8}" src="https://github.com/user-attachments/assets/28e21804-5c9b-4848-b6ee-518b0ab69ad0" />

3. Verification

The following query was executed to confirm that no blank or NULL values remained.

<img width="503" height="174" alt="{FBBB97DE-7179-4E96-A3CE-F4641A95F3FE}" src="https://github.com/user-attachments/assets/76cc7179-e37c-4642-bb53-40365de7bc34" />

# Reason for the decision

I replaced the 11 blank values with zero because the affected customers had a tenure of zero months. This indicates that they had not yet spent any time as active customers and therefore had not accumulated any total charges.

I considered deleting the records, but that would have resulted in losing useful customer information. Replacing the blanks with zero preserved the records while ensuring that TotalCharges contained valid numerical values for further analysis.


# CHECKING FOR DUPLICATES

To identify duplicate customer records using the customerID column and ensure that each customer has a unique identification number.

<img width="493" height="198" alt="{61AAB341-3020-43B5-BA05-CF9238520709}" src="https://github.com/user-attachments/assets/8bdcd7df-6cc7-4f2e-a507-6ee866c506fa" />

Observation:
The query returned no records, indicating that there are no duplicate values in the customerID column.

# TRIMMING EXTRA SPACES AND FIXING DATA TYPES

1. TRIM EXTRA SPACES: The TRIM() function was used to remove unnecessary leading and trailing spaces from the TotalCharges column.

<img width="288" height="56" alt="{D3AD7F06-11AA-434F-93DA-8BD00F362A1D}" src="https://github.com/user-attachments/assets/deaf9c5b-2d74-4309-86b2-a4887a9bf205" />

2. Handling Missing and Blank Values

The missing and blank values in TotalCharges were replaced with 0. This was done to ensure that the column could be converted into a numerical data type.

<img width="354" height="63" alt="{47AFC2B2-1137-4908-85F0-3CF11865418E}" src="https://github.com/user-attachments/assets/8ad9a75c-1988-40b6-b9d7-778ba2deb2ab" />

3. Converting the Data Type

The TotalCharges column was converted from TEXT to DECIMAL(10,2) to support numerical calculations and analysis.

<img width="360" height="62" alt="{6652C9E0-346B-4BF0-86DD-59F4A03BB7A2}" src="https://github.com/user-attachments/assets/b21aa505-ec73-4ad4-81aa-767996167a4a" />

4. Verification and confirmation of totalcharges if for sure it has converted to decimal

<img width="528" height="227" alt="{A194323F-BCFA-4439-9E8A-E284D98955A5}" src="https://github.com/user-attachments/assets/59736251-be27-4131-a29a-6379ea85640a" />


# Converting SeniorCitizen Values (0/1 to No/Yes)

To convert the SeniorCitizen column from numerical values (0 and 1) into more readable categorical values (No and Yes).

1. Checking Existing Values

The DISTINCT command was used to identify the unique values in the SeniorCitizen column.

<img width="448" height="185" alt="{D2FE60F7-F99B-4369-B950-E142B6B1A240}" src="https://github.com/user-attachments/assets/be967ed8-d10c-4115-b4fe-16fb4f8101f0" />

2. Changing the Column Data Type

The column data type was changed to VARCHAR(3) to accommodate the text values No and Yes.

<img width="321" height="61" alt="{18BE17C0-E638-423E-871D-515C497D5048}" src="https://github.com/user-attachments/assets/47ab1cfa-44ad-4709-bbcb-d14d904b6518" />

3. Converting the Values

The UPDATE statement and CASE expression were used to replace 0 with No and 1 with Yes.

<img width="601" height="80" alt="{54E98920-43F9-49C4-8E81-E6FA957CE057}" src="https://github.com/user-attachments/assets/fe3d000e-c594-44fe-a181-c29a8a91075d" />

4. Verification

The following query was used to confirm that the conversion was successful.

<img width="477" height="157" alt="{792036E4-D094-482E-BEFD-0D7101DE947B}" src="https://github.com/user-attachments/assets/2ec3b82a-c88a-4456-b20a-40c42891cfd0" />

# Creating a Tenure Group column

To group customers according to the number of months they have stayed with the company using the SQL CASE statement.

1. Creating a New Column

An additional column named TenureGroup was added to the dataset to store the customer tenure categories.

<img width="436" height="75" alt="{2F1CCFFF-F1E8-4B80-98A6-C540D5332E7A}" src="https://github.com/user-attachments/assets/6a3da4b3-a8a1-42fa-b44e-34ef51b719b2" />

2. Categorising Customers Using CASE

The CASE statement was used to classify customers into three groups based on their tenure in months.

<img width="511" height="95" alt="{4C83EB31-5100-485C-9ABB-99900A049391}" src="https://github.com/user-attachments/assets/264b22d5-6df3-4b54-a96b-0ef77f566713" />

3. Verifying the Results

The following query was used to confirm that customers were correctly assigned to their respective tenure groups.

<img width="591" height="175" alt="{307A630F-F304-42E1-ADC0-1ECE27623BD8}" src="https://github.com/user-attachments/assets/e6960c95-6176-4d30-b647-ad1f6cf8182b" />

# Renaming Contract Values

To simplify and standardise the categories in the Contract column by replacing the existing contract values with shorter and more descriptive labels.

1. Checking Existing Contract Values

The DISTINCT command was used to identify the unique contract categories in the dataset.

<img width="511" height="177" alt="{B2DA005F-293B-4BF8-B158-01D65CB93AEA}" src="https://github.com/user-attachments/assets/68bfdd96-6a3f-447b-886d-f0039d584bae" />

2. Renaming Contract Values

The SQL CASE statement was used to replace the existing contract values with the new labels.

<img width="570" height="105" alt="{2B394ED9-7617-400E-B542-51BD043480DC}" src="https://github.com/user-attachments/assets/97451cd1-3749-4d82-b0d7-18245445f94b" />

3. Verifying the Changes

The following query was used to confirm that the contract values were successfully renamed.

<img width="525" height="145" alt="{F91B7114-3225-4AC0-8E62-40A0D0835955}" src="https://github.com/user-attachments/assets/fd1903d5-22c7-4a14-afa4-6a4a061d6863" />

## Exploratory and Descriptive Analysis

After completing the data cleaning process, Exploratory Data Analysis (EDA) was conducted using SQL to examine the cleaned Telco Customer Churn dataset. The purpose was to identify patterns, understand customer behaviour and determine factors associated with customer churn.

# Overall Customer Churn Analysis

The first stage of the exploratory data analysis focused on understanding the overall customer churn situation. The objective was to determine the total number of customers, identify how many customers discontinued the service, calculate the number of retained customers and determine the overall churn rate.

1. Total Number of Customers

The following SQL query was used to determine the total number of customers in the dataset.

<img width="413" height="137" alt="{35A0794E-878B-4C7A-80A2-5041917E86BB}" src="https://github.com/user-attachments/assets/b5e5cf39-d28f-40a2-9ded-a42bf693775c" />

2. Number of Customers Who Churned

This query was used to identify and count customers who discontinued the company's services.

<img width="463" height="153" alt="{9B4AFA96-0F23-46A5-BBF5-58E15E2A7A9B}" src="https://github.com/user-attachments/assets/73fc4540-d253-4429-a949-fa2685cdcc82" />

3. Number of Retained Customers

This query was used to determine the number of customers who remained with the company.

<img width="483" height="173" alt="{7754008D-CA99-4D74-9B94-07C9716B5C40}" src="https://github.com/user-attachments/assets/adf39e26-a867-4b33-9083-7eb4d5aff9e4" />

4. Overall Customer Churn Rate

The churn rate was calculated to determine the percentage of customers who discontinued the company's services.

<img width="629" height="164" alt="{AF841CBE-3B8A-4B0D-9F29-C7B4BC6121D6}" src="https://github.com/user-attachments/assets/51d9ae05-6e87-4d76-b24b-1ca1e165557f" />

# Demographic Analysis

The demographic analysis was conducted to examine customer churn across different demographic categories. The objective was to understand how gender, senior citizen status, partner status and dependent status relate to customer churn.

SQL queries were used to group customers according to their demographic characteristics and churn status, making it easier to compare the number of customers who discontinued the company's services with those who remained.

1. Customer Churn by Gender

To examine the distribution of customer churn between male and female customers.

<img width="489" height="189" alt="{C19DBB9D-6167-4ACF-AA27-CEF3EC3C38A1}" src="https://github.com/user-attachments/assets/7724ec12-8388-4829-81fd-1b160531a5a2" />

2. Customer Churn by Senior Citizen Status

To investigate the relationship between senior citizen status and customer churn.

<img width="499" height="198" alt="{993D364C-E09C-433C-B581-39590B2E2B0D}" src="https://github.com/user-attachments/assets/46b68103-d8ea-4919-a9a5-cad720053d6e" />

3. Customer Churn by Partner Status

To examine whether customer churn differs between customers who have partners and those who do not.

<img width="527" height="212" alt="{0360E3C6-77B4-4325-B1F5-84580CFE629C}" src="https://github.com/user-attachments/assets/af7df3cd-3b6d-4f4f-8f59-c609b4c6748e" />

4. Customer Churn by Dependents

 To investigate whether customer churn patterns differ between customers with dependents and those without dependents.

 <img width="504" height="199" alt="{AD083A27-6F9F-45F5-831B-F3387FA5F08D}" src="https://github.com/user-attachments/assets/baa5b1ef-aef5-43c9-a777-008cb5119dc3" />

# Customer Account Analysis

The customer account analysis was conducted to investigate the relationship between customer account characteristics and churn behaviour. The objective was to identify how tenure group, contract type, paperless billing and payment methods relate to customer retention.

SQL queries were used to group customers according to their account characteristics and churn status, allowing comparisons between customers who discontinued the company's services and those who remained.

1. Customer Churn by Tenure Group

To investigate whether the length of time customers have stayed with the company influences their likelihood of discontinuing the service.

 <img width="502" height="240" alt="{03D73C82-72EB-499B-9898-0E0E1E98ED76}" src="https://github.com/user-attachments/assets/1c1268f8-e7b5-4b47-92fe-ac280b2c604a" />

2. Customer Churn by Contract Type

To examine how different contract types relate to customer churn.

<img width="490" height="233" alt="{52230664-83AE-4D9B-B836-847EE5DEA9DA}" src="https://github.com/user-attachments/assets/fe4a753f-24b8-446d-89e3-c2d54ad2a4a4" />

3. Customer Churn by Paperless Billing

To investigate whether customers who use paperless billing demonstrate different churn patterns compared to those who do not.

<img width="463" height="200" alt="{97949BE7-DE9D-4971-9F56-A0EB788FF945}" src="https://github.com/user-attachments/assets/cca690d0-0e98-45c1-b9b1-be29f66891a0" />

4. Customer Churn by Payment Method

To examine the relationship between customers' payment methods and their likelihood of discontinuing the company's services.

<img width="441" height="273" alt="{69411750-A6ED-4CB6-A796-EBB7298C6469}" src="https://github.com/user-attachments/assets/9e32cc63-a10b-4d4d-92e2-514252fdae4c" />

# Services Analysis

The services analysis was conducted to examine how the different services subscribed to by customers relate to their churn behaviour. The objective was to identify whether the type of services customers use influences their likelihood of discontinuing the company's services.

SQL queries were used to group customers according to their service subscriptions and churn status, allowing comparisons between customers who discontinued the services and those who remained.

1. Customer Churn by Phone Service

To investigate whether subscribing to phone services relates to customer churn behaviour.

<img width="474" height="198" alt="{15ECBBEB-2267-4B8B-BEE7-8C5996D2BF2B}" src="https://github.com/user-attachments/assets/cf9ac475-e9a3-4ae7-b468-d00a6257278f" />

2. Customer Churn by Internet Service

To examine whether the type of internet service subscribed to by customers relates to customer churn.

<img width="514" height="227" alt="{34A44E83-53A7-4A81-987D-FF9FB12B3486}" src="https://github.com/user-attachments/assets/e8749bcf-d047-4d40-8cd3-75c128d363ce" />

3. Customer Churn by Online Security

To investigate whether subscribing to online security services relates to customer churn behaviour.

<img width="537" height="212" alt="{24C7C164-B5E8-4F51-8E19-C0EFCCDF7F68}" src="https://github.com/user-attachments/assets/ff8a68e4-eb07-4ece-a507-ee2ee5c41823" />

4. Customer Churn by Tech Support

To examine whether subscribing to technical support services relates to customer churn behaviour.

<img width="494" height="208" alt="{25A6340E-E072-4F1D-8FE1-8965D76B31E3}" src="https://github.com/user-attachments/assets/814ff1c8-1a37-4dc9-a781-41f4f4b462b1" />

5. Customer Churn by Streaming TV

To investigate whether subscribing to Streaming TV services relates to customer churn behaviour.

<img width="507" height="209" alt="{398603B2-3F7F-4DD1-8556-9136FF2B98B8}" src="https://github.com/user-attachments/assets/63b306c7-fc2c-4d45-ac0d-65856132f8a5" />

6. Customer Churn by Streaming Movies

To examine whether subscribing to Streaming Movies relates to customer churn behaviour.

<img width="501" height="209" alt="{E083E47C-0A79-4AA5-9E0E-58EF6E416F0D}" src="https://github.com/user-attachments/assets/15457162-c2cd-405b-afdd-bb857fe81979" />

# Average Monthly Charges Analysis

To compare the average monthly charges of customers who churned with those who remained with the telecommunications company.

<img width="541" height="211" alt="{398A203A-8A9C-4572-A00C-41950B40CE5E}" src="https://github.com/user-attachments/assets/a99eeed8-eeb1-468e-95c2-bcc05d5a2d10" />

## Data Representation and Key Insights

This section presents the findings from the exploratory and descriptive analysis through visualisations created in Microsoft Excel. PivotTables and PivotCharts were used to examine customer churn patterns across three major categories: Demographics, Customer Account Information, and Services.

The visualisations provide a clearer understanding of the factors associated with customer churn and help identify patterns that may influence customer retention.

# Demographic Analysis

This analysis examines customer churn across different demographic characteristics, including gender, senior citizen status, partner status, and dependent status. The objective is to identify differences in churn patterns among these customer groups.

1. Churn by Gender

To examine customer churn across male and female customers and identify differences in their customer retention patterns.

Results and Key Insights:
- Among female customers, 2,549 were retained, while 939 churned.
- Among male customers, 2,625 were retained, while 930 churned.
- Female customers recorded a slightly higher churn count (939) compared to male customers (930).
- The difference in the number of churned customers between both gender groups was relatively small.

<img width="627" height="224" alt="{83A2E244-22DE-4CC8-88E0-43D068E0BF27}" src="https://github.com/user-attachments/assets/2654de30-36ba-4714-ac85-2fc08e812871" />

2. Churn by Senior Citizen Status

To examine customer churn across senior and non-senior customers and identify differences in their customer retention patterns.

Results and Key Insights:
- Among non-senior customers, 4,508 were retained, while 1,393 churned.
- Among senior customers, 666 were retained, while 476 churned.
- Non-senior customers recorded a higher churn count of 1,393 compared to 476 among senior customers.
- Although the number of churned non-senior customers was higher, the senior customer group also recorded a notable number of churn cases relative to its smaller customer count.

<img width="596" height="255" alt="{C56BAD31-FD51-426F-8E4A-7216DBEDA0AC}" src="https://github.com/user-attachments/assets/6b045a78-fa16-4963-9c83-95912aa2d91f" />

3. Churn by Partner Status

To examine customer churn among customers with and without partners and identify differences in their customer retention patterns.

Results and Key Insights:
- Among customers without a partner, 2,441 were retained, while 1,200 churned.
- Among customers with a partner, 2,733 were retained, while 669 churned.
- Customers without partners recorded a higher churn count of 1,200 compared to 669 among customers with partners.
- The difference of 531 churn cases suggests a noticeable difference in the observed churn counts between the two groups.

<img width="625" height="274" alt="{9B7D6322-5174-4244-A34B-7F923FF01AFD}" src="https://github.com/user-attachments/assets/e4e0f916-02de-49b0-9507-8084ba66f973" />

4. Churn by Dependents

To examine customer churn among customers with and without dependents and identify differences in their customer retention patterns.

Results and Key Insights:
- Among customers without dependents, 3,390 were retained, while 1,543 churned.
- Among customers with dependents, 1,784 were retained, while 326 churned.
- Customers without dependents recorded a higher churn count of 1,543 compared to 326 among customers with dependents.
- The difference of 1,217 churn cases indicates a noticeable difference in the observed churn counts between the two groups.

<img width="645" height="264" alt="{4D0E2DBB-5699-4B28-A123-1C0E8119CF3E}" src="https://github.com/user-attachments/assets/f0f407b2-8c67-4423-8cd5-28d7309f81ef" />

## Customer Account Analysis

This analysis examines customer churn across different account-related characteristics, including tenure group, contract type, paperless billing, and payment method. The objective is to understand how customer account arrangements and subscription patterns relate to customer retention and churn behaviour.

1. Churn by Tenure Group
To examine customer churn across different tenure groups and understand how the length of a customer's relationship with the company relates to customer retention.

Results and Key Insights:
- Short Tenure: 1,149 customers were retained, while 1,037 churned.
- Intermediate Tenure: 730 customers were retained, while 294 churned.
- Long Tenure: 3,295 customers were retained, while 538 churned.
- Short-tenure customers recorded the highest churn count of 1,037, while long-tenure customers recorded 538 churn cases.
- The results show a noticeable difference in churn counts across the three tenure groups, with long-tenure customers accounting for the highest number of retained customers.

2. Churn by Contract Type

To examine customer churn across different contract types and understand how subscription commitments relate to customer retention.

Results and Key Insights:
- Annually: 1,307 customers were retained, while 166 churned.
- Biennially: 1,647 customers were retained, while 48 churned.
- Monthly: 2,220 customers were retained, while 1,655 churned.
- Monthly contract customers recorded the highest churn count of 1,655, considerably higher than the other two contract categories.
- Biennial contract customers recorded the lowest churn count, with only 48 customers leaving the company.
- The findings reveal a noticeable difference in churn counts across contract types, with longer-term contracts recording fewer customer departures.

3. Churn by Paperless Billing

To examine customer churn among customers who use paperless billing and those who receive traditional paper bills, and identify differences in their customer retention patterns.

Results and Key Insights:
- No Paperless Billing: 2,403 customers were retained, while 469 churned.
- Yes Paperless Billing: 2,771 customers were retained, while 1,400 churned.
- Customers who used paperless billing recorded a higher churn count of 1,400 compared to 469 among customers who received paper bills.
- The difference of 931 churn cases indicates a noticeable difference in the observed churn counts between the two groups.

 4. Churn by Payment Method

To examine customer churn across different payment methods and identify differences in customer retention patterns based on how customers pay for their subscriptions.

Results and Key Insights:
- Bank Transfer (Automatic): 1,286 customers were retained, while 258 churned.
- Credit Card (Automatic): 1,290 customers were retained, while 232 churned.
- Electronic Check: 1,294 customers were retained, while 1,071 churned.
- Mailed Check: 1,304 customers were retained, while 308 churned.
- Electronic check recorded the highest churn count of 1,071, considerably higher than the other payment methods.
- Credit card (automatic) recorded the lowest churn count, with 232 customers leaving the company.
Both automatic payment methods recorded relatively lower churn counts compared to electronic check.

<img width="942" height="438" alt="{96C23225-AEA8-4638-8041-9A2A0A18FE72}" src="https://github.com/user-attachments/assets/0b21fc9e-c643-492d-84d6-f6ea019a346c" />

## Services Analysis

This analysis examines customer churn across different services offered by the company, including phone service, internet service, online security, technical support, streaming TV, and streaming movies. The objective is to understand how service subscriptions and the availability of additional features relate to customer retention and churn behaviour.


<img width="944" height="369" alt="{05988888-E172-4E2F-A371-D89EE50290CF}" src="https://github.com/user-attachments/assets/020afd13-269d-47ae-8de1-f7762113b3de" />

1. Churn by Phone Service

To examine customer churn among customers with and without phone service and identify differences in their customer retention patterns.

Results and Key Insights:
- With Phone Service: 4,662 customers were retained, while 1,699 churned.
- Without Phone Service: 512 customers were retained, while 170 churned.
- Customers with phone service recorded a higher churn count of 1,699 compared to 170 among customers without phone service.
- The difference in churn counts should be considered alongside the much larger number of customers who subscribed to phone service.

2. Churn by Internet Service

To examine customer churn across different internet service categories and identify differences in customer retention patterns.

Results and Key Insights:
- DSL: 1,962 customers were retained, while 459 churned.
- Fiber Optic: 1,799 customers were retained, while 1,297 churned.
- No Internet Service: 1,413 customers were retained, while 113 churned.
- Fiber optic customers recorded the highest churn count of 1,297, considerably higher than the other two categories.
- Customers without internet service recorded the lowest churn count, with 113 departures.

3. Churn by Online Security

To examine customer churn among customers with and without online security and identify differences in their customer retention patterns.

Results and Key Insights:
- No Online Security: 2,037 customers were retained, while 1,461 churned.
- Yes Online Security: 1,724 customers were retained, while 295 churned.
- No Internet Service: 1,413 customers were retained, while 113 churned.
- Customers without online security recorded the highest churn count, with 1,461 departures.
- Customers with online security recorded considerably fewer churn cases, with 295 departures.

4. Churn by Tech Support

To examine customer churn among customers with and without technical support and identify differences in their customer retention patterns.

Results and Key Insights:
- No Tech Support: 2,027 customers were retained, while 1,446 churned.
- Yes Tech Support: 1,734 customers were retained, while 310 churned.
- No Internet Service: 1,413 customers were retained, while 113 churned.
- Customers without technical support recorded the highest churn count, with 1,446 departures.
- Customers with technical support recorded considerably fewer churn cases, with 310 departures.

5. Churn by Streaming TV

To examine customer churn among customers who subscribe to streaming TV and those who do not, and identify differences in their customer retention patterns.

Results and Key Insights:
- No Streaming TV: 1,868 customers were retained, while 942 churned.
- Yes Streaming TV: 1,893 customers were retained, while 814 churned.
- No Internet Service: 1,413 customers were retained, while 113 churned.
- Customers without streaming TV recorded a higher churn count of 942 compared to 814 among customers with streaming TV.
- The difference in churn counts between the two streaming TV groups is relatively small.

6.  Churn by Streaming Movies

To examine customer churn among customers who subscribe to streaming movies and those who do not, and identify differences in their customer retention patterns.

Results and Key Insights:
- No Streaming Movies: 1,847 customers were retained, while 938 churned.
- Yes Streaming Movies: 1,914 customers were retained, while 818 churned.
- No Internet Service: 1,413 customers were retained, while 113 churned.
- Customers without streaming movies recorded a slightly higher churn count of 938 compared to 818 among customers with streaming movies.
- The difference in churn counts between the two streaming movie groups is relatively small.

## RECOMMENDATIONS

Based on the findings from the exploratory analysis and data visualisation, several customer churn patterns were identified across demographic characteristics, account arrangements, and subscribed services. The following recommendations are proposed to help the telecom company improve customer retention, strengthen customer satisfaction, and reduce customer attrition.

1.  Strengthen Customer Retention During the Early Stages of Subscription

The analysis revealed that short-tenure customers recorded 1,037 churn cases, compared with 294 among intermediate-tenure customers and 538 among long-tenure customers. This highlights the importance of paying closer attention to customers during the early stages of their relationship with the company.

- Recommendation: The company should introduce a structured customer onboarding and engagement programme. This could include welcome messages, clear explanations of available services, follow-up communication, and early support to resolve customer complaints. Special attention should be given to customers within their first 12 months of subscription to improve their initial experience and encourage long-term loyalty.

2. Encourage Customers to Adopt Longer-Term Contracts

Monthly contract customers recorded 1,655 churn cases, compared with 166 among annually contracted customers and 48 among biennially contracted customers. This indicates a noticeable difference in observed churn counts across contract categories.

- Recommendation: The company should develop attractive incentives that encourage customers to move from monthly subscriptions to longer-term contracts. These could include loyalty rewards, discounted renewal packages, additional service benefits, and flexible payment arrangements. However, the company should ensure that these offers provide genuine value rather than placing customers under unnecessary financial pressure.

3. Investigate Customer Dissatisfaction with Fiber Optic Services

Among the internet service categories, fiber optic customers recorded the highest churn count, with 1,297 departures. This makes the category an important area for further investigation.

- Recommendation: The company should conduct a focused review of its fiber optic service experience. This should include examining network reliability, connection interruptions, internet speed, pricing, installation experience, and complaint resolution. Customer feedback should also be collected to identify specific service issues. Addressing the actual causes of dissatisfaction could help improve customer confidence and retention.

4. Improve the Awareness and Value of Additional Security and Support Services

Customers without online security recorded 1,461 churn cases, compared with 295 among customers with online security. Similarly, customers without technical support recorded 1,446 churn cases, compared with 310 among customers with technical support.

- Recommendation: The company should review how it presents and delivers additional services such as online security and technical support. Customers should receive clear information about the benefits of these services, how they work, and how they can improve their subscription experience. The company could also consider affordable service bundles and accessible support packages. Further investigation should establish whether customers who subscribe to these services are more satisfied or differ in other important ways.
   
5. Review the Electronic Check Payment Experience

Electronic check users recorded 1,071 churn cases, compared with 258 among automatic bank transfer users, 232 among automatic credit card users, and 308 among mailed check users.

- Recommendation: The company should investigate the customer experience associated with electronic check payments. It should examine possible payment difficulties, transaction delays, payment failures, and the ease of completing transactions. Where appropriate, customers could be encouraged to use convenient automatic payment options through clear communication and simple enrolment processes. The objective should be to make subscription payments easier, more reliable, and more convenient.

6. Review Paperless Billing and Customer Communication

Customers using paperless billing recorded 1,400 churn cases, compared with 469 among customers who did not use paperless billing.

- Recommendation: The company should examine whether customers using paperless billing receive clear, timely, and understandable billing information. It should review the accessibility of digital bills, payment notifications, subscription reminders, and communication channels. The aim should be to ensure that customers can easily understand their bills, track payments, and resolve billing-related concerns.

7. Establish a Regular Customer Churn Monitoring System

The analysis demonstrates the importance of examining customer churn across demographics, tenure, contracts, payment methods, and service subscriptions.

- Recommendation: The company should establish a regular churn monitoring process using SQL and Excel dashboards. Important indicators such as total customers, churned customers, churn rate, average monthly charges, and customer retention patterns should be reviewed periodically. Comparing these indicators over time will help management identify emerging problems and evaluate whether retention initiatives are producing positive results.

# Overall Recommendation:

The telecom company should prioritise improving the early customer experience, strengthening fiber optic service delivery, encouraging suitable long-term subscriptions, reviewing electronic check payments, and improving access to valuable support services. These actions should be supported by continuous customer feedback and regular data monitoring to ensure that retention decisions are based on evidence and measurable results.

## THE DASHBOARD

<img width="762" height="458" alt="{7F85DF6E-D756-45EC-88D5-9BB486335732}" src="https://github.com/user-attachments/assets/5a025646-4b20-4735-88d3-394d56895851" />


## CONCLUSION

This project analysed the Telco Customer Churn dataset to identify customer retention patterns and understand factors associated with customer attrition. MySQL was used for data cleaning, preparation, and exploratory analysis, while Microsoft Excel was used to create PivotTables, charts, and visual representations of the findings.

The analysis examined churn across demographic characteristics, customer account information, payment methods, and subscribed services. Key findings highlighted notable churn patterns among short-tenure customers, monthly contract subscribers, fiber optic users, and customers without online security or technical support.

Based on these findings, practical recommendations were provided to improve customer experience, strengthen retention strategies, and support data-driven business decisions.

Overall, this project demonstrates how SQL and Excel can be applied to transform raw customer data into meaningful insights that help businesses better understand customer behaviour and make informed decisions.

## THANK YOU
