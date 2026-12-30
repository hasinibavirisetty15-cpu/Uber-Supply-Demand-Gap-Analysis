# Uber Supply–Demand Gap Analysis

## Project overview
A reproducible analysis of Uber request outcomes using the supplied CSV. It studies customer demand by hour and pickup point and distinguishes completed trips, driver-labelled cancellations, and No Cars Available events.

## Business problem and objectives
Understand when and where request outcomes indicate a service gap, clean mixed-format request data, create a working Excel dashboard, run SQL analysis, and communicate evidence-based recommendations.

## Dataset
6,745 requests, six original columns, 2016-07-11 to 2016-07-15. The raw source is in `data/Uber_Request_Data.csv`.

## Tools
Python 3.12; Pandas, NumPy, Matplotlib, Seaborn, openpyxl, nbformat and nbclient; SQLite; Microsoft Excel.

## Workflow
1. Preserve the original CSV on Raw Data. 2. Parse timestamps with day-first mixed-format handling and derive request hour/date/time band. 3. Retain missing driver IDs and drop timestamps without imputation. 4. Analyze status, hour, pickup point, and time band. 5. Execute SQL and save result CSVs. 6. Review the interactive Excel dashboard and PDF report.

## Key findings
- Total requests: 6,745. Completed 2,831 (42.0%); Cancelled 1,264 (18.7%); No Cars Available 2,650 (39.3%).
- Peak hour: 18:00 (510 requests).
- Operational unsuccessful-request indicator: 3,914 (58.0%). This does not measure actual available driver supply.
- Highest unsuccessful time band: Evening (66.1%).

## Dashboard
`excel/Uber_Supply_Demand_Dashboard.xlsx` contains raw and cleaned data, cleaning notes, analysis tabs, formula-backed KPI cards, date/pickup/status filters, and charts. Excel Desktop recalculates formulas and updates charts from the helper tables.

## SQL analysis
`sql/uber_supply_demand_analysis.sql` contains SQLite table setup and 16 analytical queries. Actual SQLite outputs are in `results/sql/`; the executed database is `results/uber_analysis.sqlite`.

## Notebook
Open `notebooks/Sample_EDA_Submission_Template.ipynb` in Jupyter or VS Code. It is the supplied template completed with the project and executed outputs. Place the data in the sibling `data` folder as provided.

## Recommendations
Focus dispatch review on the observed high-volume/high-failure periods; test pickup-specific driver positioning or incentives with a baseline; collect actual online supply and cancellation reasons; do not interpret associations as causal evidence.

## Repository contents
- `data/`: source and cleaned CSV.
- `excel/`: dashboard workbook.
- `sql/`: SQLite analysis script.
- `notebooks/`: completed supplied EDA template.
- `visualizations/`: generated PNG charts.
- `reports/`: final PDF.
- `results/`: summaries, SQL CSVs, and SQLite database.
- `presentation/`: video script and explanation guide.

## Validation status
Source reconciliation and SQL statements are executed by the build workflow. Excel file structure and formulas are checked programmatically, but interactive recalculation is intended for Microsoft Excel Desktop. The notebook is executed from start to finish with no cell errors. No GitHub upload is claimed.

