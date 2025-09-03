# utils/db_connection.py
from sqlalchemy import create_engine

# Create SQLite database (file: cricbuzz.db in project folder)
engine = create_engine("sqlite:///cricbuzz.db", echo=False, future=True)

def get_engine():
    """Return the SQLAlchemy engine."""
    return engine
