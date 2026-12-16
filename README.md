# Fleet Logistics KPI Engine

Relational SQLite, Python, and Excel analytics pipeline for fleet load factor, net profitability, fuel budget variance, and route SLA tracking.

## Stack
- **SQLite (`logistics.db`):** Normalized `routes`, `vehicles`, and `trips` tables (`sql/schema.sql`, `sql/seed.sql`)
- **SQL KPIs:** Per-trip load factor, net KES, fuel overrun flags, and SLA status (`sql/kpis.sql`, `sql/fleet_summary.sql`)
- **Python (`scripts/summarize_fleet.py`):** Automated SQLite-to-CSV summary generator (`data/fleet_summary.csv`)
- **Excel:** Trip KPI & fleet class modeling (`data/trip_kpis.csv`, `data/fleet_summary.csv`)
