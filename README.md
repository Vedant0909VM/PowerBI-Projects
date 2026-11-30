# Power BI Business Intelligence & Interactive Dashboards Portfolio
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?style=flat)
![DAX](https://img.shields.io/badge/DAX-Data%20Modeling-0078D4?style=flat)
![Power Query](https://img.shields.io/badge/Power%20Query-M%20ETL-217346?style=flat)
![SQL Server](https://img.shields.io/badge/SQL%20Server-TSQL-CC2927?style=flat)

A collection of end-to-end business intelligence reports built in **Microsoft Power BI Desktop**. These projects showcase SQL Server and Excel data integration, Power Query (`M`) ETL transformations, DAX calculated columns, multi-page report architecture, custom bookmark navigation, and interactive cross-filtering.

---

## Repository Structure

```text
├── Project 2 Power BI.pbix     # Prism Insurance Policy, Claims & Customer Feedback Interactive Report
├── Project 3 Power BI.pbix     # UPI Digital Payments & Account Balance Analytics Interactive Report
└── README.md                   # Data modeling, ETL pipeline & report documentation
```

> **How to View:** Download either `.pbix` file and open it in **Power BI Desktop** to interact with all slicers, bookmarks, and drill-through tables using the embedded dataset.

---

## Portfolio Overview

| Report File | Business Domain | Data Sources | Key Power BI Features | Pages & Visuals |
| :--- | :--- | :--- | :--- | :--- |
| **`Project 2 Power BI.pbix`** | Insurance & Claims Analytics | SQL Server (`Insurancedb`) + Excel | Power Query (`M`) feature engineering, KPI Cards, Ribbon/Donut/Bar/Line Charts, Drill-Through Table, Action Button | 2 Pages \| 15 Visuals |
| **`Project 3 Power BI.pbix`** | FinTech & UPI Digital Payments | Excel (`UPI+Transactions.xlsx`) | Power Query time-parsing, DAX `Age Groups` column, 10-Slicer Filter Panel, Bookmark Navigator (4 chart states), Matrix | 2 Pages \| 26 Visuals \| 4 Bookmarks |

---

## Project 1: Prism Insurance Policy & Claims Analytics (`Project 2 Power BI.pbix`)

### Objective
Build an executive insurance analytics dashboard for **Prism Insurance Pvt. Ltd.** to monitor total premiums, coverage exposure, claim payouts, policy lifecycle status, and customer feedback across policy types and policyholder age groups.

### Data Integration & Power Query (`M`) ETL
* **SQL Server (`localhost` → `Insurancedb.dbo.InsuranceData`):** Imported 15 core policy and claim attributes (`PolicyNumber`, `CustomerID`, `Gender`, `Age`, `PolicyType`, `PolicyStartDate`, `PolicyEndDate`, `PremiumAmount`, `CoverageAmount`, `ClaimNumber`, `ClaimDate`, `ClaimAmount`, `ClaimStatus`).
* **Excel (`Insurance+Customer+Feedback.xlsx`):** Imported customer feedback records (`Customer Name`, `Feedback`) with promoted headers and standardized text types.
* **Custom `M` Transformations:**
  * **Policy ID Standardization:** Formatted numeric policy IDs with a `"P"` prefix (`"P" & Text.From(Number.RoundDown([PolicyNumber]))`).
  * **Demographic Segmentation (`Age Group`):** Classified policyholders into three cohorts:
    ```powerquery
    if [Age] <= 24 then "Young Adult" else if [Age] <= 60 then "Adult" else "Elder"
    ```
  * **Policy Lifecycle Classification (`Active/Inactive`):** Flagged policy status dynamically against the reporting cutoff date (`2024-12-10`):
    ```powerquery
    if [PolicyEndDate] <= #date(2024, 12, 10) then "Inactive" else "Active"
    ```

### Report Architecture & Visuals
* **Page 1 — Executive Overview (`13 Visuals`):**
  * **KPI Summary Cards:** Total Premium Amount, Total Coverage Amount, Total Claim Amount, and Total Policyholders.
  * **Interactive Slicers:** Filter across `PolicyNumber`, `CustomerID`, and `ClaimNumber`.
  * **Analytical Charts:**
    * *Number of Claims by Claim Status* (Ribbon Chart)
    * *Premium Amount by Policy Type* (Bar Chart)
    * *Claim Amount by Age Group* (Line Chart)
    * *Active vs. Inactive Policies* (Donut Chart)
  * **Coverage Matrix:** Cross-tabulates `Sum(CoverageAmount)` across `PolicyType` and `ClaimStatus`.
* **Page 2 — Policy & Claims Detail Ledger (`2 Visuals`):**
  * Full 15-column tabular drill-down displaying granular policy dates, customer demographics, premiums, coverage, and claim statuses, paired with an interactive **Back** navigation button.

---

## Project 2: UPI Digital Payments & Balance Analytics (`Project 3 Power BI.pbix`)

### Objective
Analyze digital payment flows, account balance trajectories, merchant activity, and customer demographics across monthly 2024 UPI transactions.

### Data Preparation (`Power Query M` & `DAX`)
* **Source Data (`UPI+Transactions.xlsx`):** Ingested 20 transactional attributes covering sender/receiver banks, city, device type, payment method, transaction type, merchant, purpose, currency, and account numbers.
* **Power Query (`M`) Cleaning:**
  * Extracted standalone `time` values from combined datetime strings in `TransactionTime` using `Splitter.SplitTextByEachDelimiter({" "}, QuoteStyle.None, true)`.
  * Cast `CustomerAccountNumber` and `MerchantAccountNumber` to `text` to prevent numeric rounding or scientific-notation truncation.
* **DAX Calculated Column (`Age Groups`):**
  ```dax
  Age Groups = IF('UPI Transactions'[CustomerAge] <= 25, "A1", IF('UPI Transactions'[CustomerAge] <= 35, "A2", "A3"))
  ```

### Report Architecture & Visuals
* **Page 1 — Monthly Transaction & Balance Trends (`15 Visuals`, `4 Bookmarks`):**
  * **10-Dimension Slicer Panel:** Interactive dropdown filters for `BankNameSent`, `BankNameReceived`, `City`, `Gender`, `Age Groups`, `DeviceType`, `PaymentMethod`, `TransactionType`, `MerchantName`, and `Purpose` (plus a report-level `Currency` filter).
  * **Bookmark-Driven Chart Switcher:** Uses a **Bookmark Navigator** to toggle cleanly between four monthly 2024 views without cluttering the canvas:
    1. *Transactions by Month [Line] (Year2024)*
    2. *Transactions by Month [Column] (Year2024)*
    3. *Balance by Month [Line] (Year2024)*
    4. *Balance by Month [Column] (Year2024)*
* **Page 2 — Multi-Dimensional Financial Matrix (`11 Visuals`):**
  * Synchronizes the 10-slicer control panel with a hierarchical **Matrix (Pivot Table)** aggregating `Sum(Amount)` and `Sum(RemainingBalance)` by `Month`, `City`, and `Currency`.

---

## Tools & Skills Demonstrated
* **Power BI Desktop:** Data Modeling, Power Query (`M`) ETL, DAX Calculated Columns, Bookmarks & Bookmark Navigator, Action Buttons, Matrix & KPI Card Visuals
* **Data Engineering & BI:** SQL Server & Excel Integration, Demographic Cohort Segmentation, Time-Series Trend Analysis, Multi-Dimensional Slicing

---

## Author
**Vedant Mankar** — [GitHub Profile](https://github.com/Vedant0909VM)
