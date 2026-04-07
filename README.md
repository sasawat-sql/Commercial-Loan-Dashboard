# 🏦 Commercial Loan Portfolio Analysis
> *Interactive Power BI Dashboard for Commercial Loan Portfolio Analysis, featuring Risk Segmentation (S1-S3) and Sector-based Credit Monitoring.*

---

## 📊 1. Portfolio Overview
<img width="100%" alt="03_Loan_Portfolio_Overview" src="https://github.com/user-attachments/assets/f6831870-209f-4528-bc94-a24bd8f02f1a" />
*Figure 1: Comprehensive view of portfolio health, risk segmentation, and key metrics.*

---

## 🔍 2. Sector Risk Deep-Dive
<img width="100%" alt="04_Loan_Portfolio_by_Sector_Focus" src="https://github.com/user-attachments/assets/c34403b1-f0a5-456d-921b-7fc894be4698" />
*Figure 2: Analysis of outstanding balances and risk distribution across business sectors.*

---

## ⚙️ 3. Data Connection & Extraction (Python)
Instead of a manual import, I utilized a **Python Script** within Power BI to establish a secure connection to the SQLite database. This ensures a scalable and automated data pipeline.

```python
import sqlite3
import pandas as pd

# Connect to the local SQLite database
db_path = r'C:\Database\LoanPortfolio.db' # Representative path
conn = sqlite3.connect(db_path)

# Query data from the prepared SQL View
df = pd.read_sql_query("SELECT * FROM v_loan_summary", conn)

conn.close()
Note: This method demonstrates my ability to integrate Python with Power BI for more robust data handling and automated reporting.

---

## 🛠️ Technical Stack
* **Data Visualization:** Power BI Desktop
* **Data Modeling:** Star Schema / Portfolio Segmentation (S1, S2, S3)
* **Storage:** SQL (SQLite) & CSV Dataset
