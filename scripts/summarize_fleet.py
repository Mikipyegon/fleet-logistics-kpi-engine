import csv, sqlite3

conn = sqlite3.connect("logistics.db")
query = open("sql/fleet_summary.sql").read()
rows = conn.execute(query).fetchall()
with open("data/fleet_summary.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["fleet_type", "trips", "avg_load_pct", "total_net_kes"])
    w.writerows(rows)
for r in rows:
    print(r)
conn.close()
