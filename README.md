Credit Card Fraud Risk Analysis (Python and MySQL)

Exploratory data analysis and SQL risk segmentation on the Kaggle Credit Card Fraud Detection dataset (mlg-ulb/creditcardfraud), combining Python (pandas, matplotlib, seaborn) in Jupyter Notebook with MySQL Server 8.4 and MySQL Workbench.

Key Risk KPIs

- Total Transactions: 284,807 (Full dataset across creditcard.ipynb and fintech_fraud.creditcard_txns)
- Total Fraud Transactions: 492 (Minority class, Class = 1)
- Overall Fraud Rate: 0.1727% (Severe class imbalance)
- Total Dollar Volume: $25,162,590.01 (Total transaction value across all rows)
- Total Fraud Dollars: $60,127.97 (Total value of fraudulent transactions)
- Fraud Dollar Share: 0.2390% (Fraud accounts for a larger share of dollars than transaction count)
- Average Fraud Ticket: $122.21 (Pulled upward by high-value fraudulent charges)

Key Findings

- Low-Dollar Testing vs. High-Dollar Loss: The Under $10 bucket accounts for 249 of the 492 fraud transactions (0.256% fraud rate) but only $458.90 in fraud dollars, consistent with small-value card testing. By contrast, the $200+ bucket has 85 fraud transactions (0.290% fraud rate) and drives $46,965.89 in fraud dollars (~78.1% of total fraud loss), followed by $50 to $199.99 (102 fraud transactions, 0.155% fraud rate, $11,138.15 fraud dollars).
- Overnight Time-of-Day Spikes: Hourly profiling shows sharp overnight risk. Hour 2 reaches a 1.713% fraud rate (57 fraud transactions out of 3,328, $4,517.98 fraud amount), while higher-value fraud charges also appear in morning windows such as Hour 7 (23 fraud transactions, $2,757.78 fraud amount, 0.318% fraud rate).

Repository Structure

- README.md: Project overview, KPI summary, and risk findings
- creditcard.ipynb: Exploratory data analysis, class imbalance and hourly profiling, hourly_fraud_pattern.png generation, and MySQL load script
- hourly_fraud_pattern.png: Hourly fraud pattern chart exported from creditcard.ipynb
- sql/fraud_risk_analysis.sql: Database and table setup plus SQL queries for hourly trends, amount buckets, and headline KPIs

How to Run

1. Run creditcard.ipynb to explore the dataset, generate hourly_fraud_pattern.png, prepare creditcard_sql_summary.csv, and load rows into fintech_fraud.creditcard_txns (using an environment variable or local prompt rather than committing database passwords to GitHub).
2. Execute sql/fraud_risk_analysis.sql in MySQL Workbench connected to MySQL Server 8.4 (localhost:3306) to reproduce the hourly, amount-bucket, and KPI tables.