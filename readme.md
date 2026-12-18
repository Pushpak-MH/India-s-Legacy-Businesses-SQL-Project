# India's Legacy Businesses — SQL & Power BI Analysis (1736–1959)

An end-to-end data analytics project combining a normalized **3NF MySQL relational database**, **10 analytical SQL queries**, and an interactive **Power BI Desktop dashboard** exploring 92 of India's oldest surviving legacy businesses across 20 states/UTs and 15 industry sectors.

---

## Dashboard Preview

![India's Legacy Businesses Power BI Dashboard](powerbi/dashboard_preview.png)

---

## Project Overview

This project examines the longevity, sector resilience, founding eras, and regional distribution of Indian companies founded between **1736 and 1959**—demonstrating the full analytics workflow from relational schema design and SQL querying to interactive executive visualization in Power BI.

### Key Highlights
- **Database:** 3NF relational MySQL schema (`indian_businesses`, `sectors`, `states`) enforcing `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, and `CHECK` constraints.
- **SQL Analysis:** 10 analytical queries using multi-table `INNER JOIN`s, `GROUP BY` / `HAVING`, `CASE WHEN` era segmentation, CTEs (`WITH`), and `RANK()` window functions.
- **Power BI Dashboard:** Star Schema data model, Power Query cleaning (header promotion and type formatting), calculated `Founding Era` column, KPI cards, bar/column charts with data labels, and an interactive tile slicer.

---

## Key Findings

- **92 Legacy Businesses** spanning **15 Industry Sectors** and **20 States/UTs**.
- **Top Sector:** Banking & Finance leads with **20 companies (21.7%)**, followed by FMCG & Food, Conglomerates, and Manufacturing & Engineering.
- **Peak Founding Era:** **1901–1947** accounts for the largest share (**54.3%**), followed by **1850–1900**.
- **Regional Concentration:** **West** and **South** zones hold the highest concentration of legacy enterprises.
## Power BI Interactive Dashboard

![India's Legacy Businesses Power BI Dashboard](Power%20BI%20Project.png)
