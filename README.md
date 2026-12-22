# Loan Default Risk Analysis

End-to-end credit risk and loan default analysis of *308K loans* using *Python, **SQL, and **Power BI* to identify key drivers of borrower default.

![Loan Default Risk Dashboard](dashboard_preview.png)

## Key Findings
* *Overall Portfolio:* Analyzed 308K loans with an overall default rate of *19.64%, total funded volume of *$4B*, and an average interest rate of **13.25%*.
* *Credit Grade Impact:* Default rates rise sharply with lower credit grades, from *5.82% (Grade A)* to *49.49% (Grade G)*.
* *Loan Term:* 60-month loans default at more than double the rate of 36-month loans (*32.09%* vs. *15.58%*).
* *Debt-to-Income (DTI):* Borrowers with a DTI over 30 default at *28.84%, compared to **14.60%* for borrowers with a DTI under 10.
* *Annual Income:* Lower-income borrowers (under $30k) show a *22.74%* default rate vs. *15.96%* for borrowers earning over $100k.

## Repository Files
* default_model.ipynb – Data cleaning, exploratory analysis, and predictive modeling in Python
* analysis.sql – SQL queries validating default rates across credit grade, loan term, DTI, and income bands
* dashboard.pdf – High-resolution export of the interactive Power BI dashboard
* dashboard_preview.png – Visual snapshot of the Power BI dashboard
