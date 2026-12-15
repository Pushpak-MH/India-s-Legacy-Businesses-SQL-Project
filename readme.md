# Indian Legacy Businesses Relational SQL Analysis

This is an end-to-end MySQL database of Legacy Indian Companies — a curated sample of **92 prominent companies** (founded between **1736 and 1959**) across **20 states/UTs** and **15 sectors**.

## Objective
Long-surviving enterprises reveal which sectors, geographic hubs, and ownership structures withstand centuries of economic and regulatory shifts. Inspired by global corporate longevity studies.

---

## What This Project Shows
- **Normalized Relational Schema (`project_mysql.sql`):** Three linked tables—`indian_businesses`, `sectors`, and `states`—using `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, and `CHECK` constraints to keep data clean and consistent.
- **Sector & Longevity Analysis:** Evaluates founding-year spans, average company age (as of 2026), pre-1850 pioneers (led by the **Wadia Group**, founded in 1736), and top sectors (led by **Banking & Finance** with 20 companies / 21.7%).
- **Geographic & Historical Era Trends:** Compares zonal and state-level concentration (led by the **West Zone** and **Maharashtra**) alongside historical founding eras (`CASE WHEN`).
- **Ownership & Market Listing Insights:** Uses Common Table Expressions (`WITH`) and window functions (`RANK() OVER (PARTITION BY ...)`) to compare `Private`, `PSU`, `Private Conglomerate`, and `Cooperative` enterprises and their public listing rates.

---

## Project Files
- `project_mysql.sql` — Database creation, schema constraints, data inserts, and 10 analytical SQL queries.
- `README.docx` — Initial project notes and objective draft.

---

## How to Run
1. Open `project_mysql.sql` in **MySQL Workbench**.
2. Execute the script to create `india_legacy_businesses`, populate the tables, and run the analytical queries.