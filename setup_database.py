import os
import sqlite3

DB_FILE = "cricbuzz.db"

def run_schema():
    # Delete old DB for fresh start
    if os.path.exists(DB_FILE):
        os.remove(DB_FILE)
        print("🗑️ Old cricbuzz.db deleted.")

    schema_path = os.path.join("sql", "schema.sql")

    # Read schema.sql
    with open(schema_path, "r", encoding="utf-8") as f:
        sql_script = f.read()

    # Debug: Show first part of file
    print("📄 First 200 chars of schema.sql:\n", sql_script[:200])

    # Create DB and run schema
    conn = sqlite3.connect(DB_FILE)
    cursor = conn.cursor()
    cursor.executescript(sql_script)
    conn.commit()

    # Verify tables
    cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
    print("📋 Tables in DB:", cursor.fetchall())

    conn.close()
    print("✅ SQLite database and tables created.")

if __name__ == "__main__":
    run_schema()
