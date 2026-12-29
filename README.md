# Bank Loan Data Analytics & Business Intelligence Project

An end-to-end banking and lending analytics project using MySQL, Microsoft Excel, Tableau, and Power BI. The supplied project description covers a dataset with 65,000+ banking records and analysis of loan funding, collections, repayment behaviour, borrower segments, and portfolio risk.

## Project objectives

- Analyze loan applications, funded amounts, and repayment collections.
- Review loan performance and repayment behaviour.
- Explore delinquency and default trends.
- Compare loan distribution across categories and borrower segments.
- Track financial and risk-related indicators.
- Present findings through interactive business intelligence dashboards.

## Repository structure

```text
Bank-Loan-Data-Analytics/
├── MySQL/
│   └── Bank_Data_queries(MySQL).sql
├── Excel/
│   └── Bank Data Analytics-Dashboard(Excel).xlsx
├── Tableau/
│   └── Bank_Data_Analytics_Dashboard(Tableau).twbx
├── PowerBI/
│   └── Bank_Data_Analytics_Dashboard(PowerBI).pbix
├── .gitignore
└── README.md
```

The four supplied project files were copied without editing. No separate dashboard image files were supplied, so this repository does not add screenshots.

## Tools and project files

| Tool | File | Verified contents |
| --- | --- | --- |
| MySQL | `MySQL/Bank_Data_queries(MySQL).sql` | Database/table setup and SQL analysis queries for loan totals, funded amount, interest, collections, verification status, year trend, and loan segments. |
| Microsoft Excel | `Excel/Bank Data Analytics-Dashboard(Excel).xlsx` | A `Dashboard` sheet, `Charts & Slicers`, a `Banking Data` sheet, and summary sheets for collection, interest, loan count, funding, trends, state, religion, purpose, grade, status, age group, and branch performance. |
| Tableau | `Tableau/Bank_Data_Analytics_Dashboard(Tableau).twbx` | Packaged Tableau workbook with an embedded `.hyper` data extract. |
| Power BI | `PowerBI/Bank_Data_Analytics_Dashboard(PowerBI).pbix` | Power BI report package with an embedded data model. |

## KPIs and analysis represented in the supplied files

The SQL file contains a total row count and labeled analysis for total funded amount, total interest, total collection, total loans, loans marked not verified, loan trend by disbursement year, and distributions by state, religion, grade, loan status, age group, and purpose category. The Excel workbook also includes a branch performance summary.

The project description additionally names average interest rate and delinquent/default rates as KPIs. Those measures are not explicit in the supplied SQL section headings or Excel sheet names; review the dashboard files to confirm their presentation before citing them as completed dashboard metrics. No numeric results are reproduced here.

## Workflow

1. Review and prepare the banking data for analysis.
2. Use MySQL queries to count, filter, group, and summarize loan data.
3. Use Excel sheets, charts, and slicers for supporting analysis and reporting.
4. Open the packaged Tableau workbook and Power BI report to explore their dashboards.
5. Use the views to discuss portfolio performance, repayment patterns, and risk indicators.

The supplied SQL file has 13 `SELECT` statements. It creates `loan_data1`, but its status-wise query refers to `loan_data`; that statement may need a table-name correction in a working copy before execution. The original file in this repository remains unchanged.

## Opening the project files

- **MySQL:** Open the `.sql` file in MySQL Workbench or another MySQL client. Review the database/table setup and confirm the source data is loaded before running the queries.
- **Excel:** Open the `.xlsx` file in Microsoft Excel. Use the `Dashboard`, `Charts & Slicers`, and summary sheets to review the workbook.
- **Tableau:** Open the `.twbx` file in Tableau Desktop or Tableau Public.
- **Power BI:** Open the `.pbix` file in Power BI Desktop.

## Data and sharing note

The Excel workbook includes a `Banking Data` sheet with 65,536 worksheet rows and columns for account ID, client name, and date of birth. The Tableau package contains an embedded data extract, and the Power BI file contains an embedded model. This repository therefore includes row-level financial data inside the supplied files. Publish or share this repository only if you have authorization to disclose that data. The files were preserved as supplied and were not anonymized.

## Skills demonstrated

SQL, MySQL, Microsoft Excel, Power BI, Tableau, data preparation, data validation, exploratory analysis, KPI reporting, data visualization, business intelligence, and financial data analysis.
