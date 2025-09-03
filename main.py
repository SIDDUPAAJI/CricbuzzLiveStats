# main.py
import streamlit as st
import pandas as pd
from utils.db_connection import get_engine

st.set_page_config(page_title="Cricbuzz LiveStats", layout="wide")
st.title("🏏 Cricbuzz LiveStats — Starter App")

engine = get_engine()

# Query Teams and Players
query = """
SELECT p.player_id, p.full_name, p.playing_role, t.team_name, t.country
FROM Players p
LEFT JOIN Teams t ON p.team_id = t.team_id
"""

df = pd.read_sql(query, engine)

st.subheader("📋 Players Table")
st.dataframe(df, use_container_width=True)

st.success("✅ Connected to SQLite DB and displaying data successfully!")
