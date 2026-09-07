import os
import psycopg2

# Python safely pulls the password from your local machine's memory
conn = psycopg2.connect(
    dbname = "healthcare-sql-sandbox",
    host = "localhost",
    port = "5432",
    user = "postgres",
    password = os.environ.get("DB_PASSWORD") 
)
cursor = conn.cursor()
cursor.execute("""
SELECT pid, query, state, now()-query_start AS run_time
FROM pg_stat_activity
WHERE state = 'active'
AND now()-query_start > INTERVAL '5 seconds'
AND pid <> pg_backend_pid()
""")

rows = cursor.fetchall() 

if rows:
  for row in rows:
    print(f"Alert: {row[0]} {row[1]} {row [2]} {row[3]}")
else:
  print("System performance is stable")

cursor.close()
conn.close()
