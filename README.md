# Bank-Transaction-Analysis-using-Mysql

## 📌 Project Overview
This project focuses on analyzing banking transaction data using **MySQL** to uncover suspicious patterns and potential fraud indicators. The goal is to generate meaningful insights from raw transactional data using SQL queries.

---

## 🎯 Aim of the Project
- Identify unusual or suspicious banking activities  
- Analyze customer accounts, balances, and transactions  
- Detect fraud indicators using SQL queries  
- Demonstrate real-world usage of SQL in the banking domain  

---

## 🏦 Domain
Banking & Financial Services

---

## 🛠️ Technologies Used
- MySQL
- SQL (DDL, DML, DQL)
- MySQL Workbench

---

## 📂 Dataset Description
The dataset is **synthetic but realistic**, inspired by open banking transaction records.

### Tables Used:
- **Customers**
- **Accounts**
- **Transactions**
- **Branches**

Primary and foreign keys are used to maintain **data integrity** and represent real-world banking relationships.

---

## 🧩 Database Design
- Entity Relationship Diagram (ERD) created
- Proper use of:
  - Primary Keys
  - Foreign Keys
  - Constraints

---

## 🧪 SQL Concepts Used
- CREATE, INSERT, SELECT
- JOINs
- GROUP BY & HAVING
- Subqueries
- Aggregate Functions (SUM, COUNT, AVG)
- Filtering & Sorting

---

## 🔍 Problem Statements & Solutions

### 1️⃣ Balance Mismatch Detection
Identified customers whose recorded balance does not match deposits minus withdrawals.

### 2️⃣ High-Value Transactions
Detected transactions above ₹8,00,000 as potential fraud indicators.

### 3️⃣ Multiple Large Withdrawals in a Day
Flagged accounts with more than 3 withdrawals or withdrawals exceeding ₹10,00,000 in a single day.

### 4️⃣ Dormant Accounts with Sudden Activity
Identified inactive accounts that suddenly started transacting.

### 5️⃣ Excessive Deposits Compared to Average
Detected customers depositing unusually high amounts compared to the overall average.

### 6️⃣ Customers with Multiple Accounts
Identified customers linked to more than one account (possible structuring or VIP cases).

### 7️⃣ Branches with Excessive Transactions
Highlighted branches handling unusually high transaction volumes.

---

## 📊 Key Insights
- Fraud-prone transactions were successfully flagged
- Balance reconciliation helped identify data inconsistencies
- Customer behavior trends were analyzed for better decision-making
- SQL proved effective for large-scale transaction analysis

---

## 🏁 Conclusion
This project demonstrates how **SQL can be applied to real-world banking systems** for fraud detection and data analysis. It strengthened my understanding of database design, query optimization, and analytical problem-solving.

---

## 👩‍💻 Author
**Rukhsar Shirgaonkar**
**Rukhsar Shirgaonkar**  
SQL Developer | Fresher  
