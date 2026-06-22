import warnings
import pyodbc
import pandas as pd

warnings.filterwarnings(
    "ignore",
    message="pandas only supports SQLAlchemy"
)

from config import TABLE_NAME


def get_connection():

    conn_str = (
        r"DRIVER={ODBC Driver 17 for SQL Server};"
        r"SERVER=(localdb)\MSSQLLocalDB;"
        r"DATABASE=FileStreamingDB;"
        r"Trusted_Connection=yes;"
    )

    return pyodbc.connect(conn_str)


def fetch_data():

    conn = get_connection()

    query = f"""
    SELECT *
    FROM {TABLE_NAME}
    ORDER BY Id
    """

    df = pd.read_sql(query, conn)

    conn.close()

    return df