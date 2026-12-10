
from typing import Dict, Optional
from exception.exceptions import DatabaseConnectionError
from util.property_util import PropertyUtil

try:
    import pyodbc
except ImportError:
    pyodbc = None


class DBConnection:
    connection = None

    @staticmethod
    def _parse_connection_string(conn_str: str) -> Dict[str, str]:
        params: Dict[str, str] = {}

        for part in conn_str.split(";"):
            if "=" in part:
                k, v = part.split("=", 1)
                params[k.strip()] = v.strip()

        return params

    @staticmethod
    def get_connection(file_path: Optional[str] = None):

        if DBConnection.connection is not None:
            try:
                cursor = DBConnection.connection.cursor()
                cursor.execute("SELECT 1")
                cursor.close()
                return DBConnection.connection
            except Exception:
                DBConnection.connection = None

        conn_str = PropertyUtil.get_property_string(file_path)
        params = DBConnection._parse_connection_string(conn_str)

        if pyodbc is None:
            raise DatabaseConnectionError(
                "pyodbc is not installed. Run 'pip install pyodbc'."
            )

        odbc_conn_str = (
            f"DRIVER={{{params['driver']}}};"
            f"SERVER={params['host']};"
            f"DATABASE={params['database']};"
            f"Trusted_Connection={params['trusted_connection']};"
            f"TrustServerCertificate=yes;"
        )

        try:
            DBConnection.connection = pyodbc.connect(
                odbc_conn_str,
                autocommit=False
            )

            return DBConnection.connection

        except Exception as exc:
            raise DatabaseConnectionError(
                f"Failed to connect to SQL Server database: {exc}"
            ) from exc

    @staticmethod
    def close_connection() -> None:
        if DBConnection.connection is not None:
            try:
                DBConnection.connection.close()
            finally:
                DBConnection.connection = None
