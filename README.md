# Uber Supply–Demand Gap Analysis

An exploratory analysis of Uber ride-request outcomes using the supplied request dataset. The project examines demand by hour and pickup point and distinguishes completed trips, driver-labelled cancellations, and requests marked **No Cars Available**.

## Key findings

- Total requests: 6,745.
- Completed: 2,831 (42.0%).
- Cancelled: 1,264 (18.7%).
- No Cars Available: 2,650 (39.3%).
- Peak request hour: 18:00 (510 requests).
- Evening unsuccessful-request rate: 66.1%.

The unsuccessful-request measure is an operational indicator based on request outcomes; it does not directly measure the number of available drivers or prove why a request failed.

## Tools

Python, Pandas, NumPy, Matplotlib, Seaborn, SQLite, SQL, Excel.

## Files in this repository

- `EDA_Submission.ipynb` — completed exploratory data analysis notebook.
- `Uber_Supply_Demand_Dashboard.xlsx` — Excel dashboard workbook.
- `uber_supply_demand_analysis.sql` — SQLite setup and 16 analytical queries.
- `Uber_Supply_Demand_Gap_Final_Report.pdf` — project report.
- `01_*.png` to `15_*.png` — exported analysis charts (some sequence numbers are intentionally absent).
- `*_summary.csv` and `driver_cancellations_by_hour_pickup.csv` — supporting result tables.
- `uber_analysis.sqlite` — SQLite analysis database.

## Open the project

Open the notebook in Jupyter or VS Code. The original source dataset is not included in this repository, so a fresh notebook run requires the supplied Uber request CSV. The committed notebook and analysis outputs are available to review directly on GitHub.

## Limitations

The dataset records request outcomes and timestamps, not live driver availability, destinations, or cancellation reasons. Findings are descriptive associations and should not be interpreted as causal explanations.
