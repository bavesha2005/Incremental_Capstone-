import os
import tempfile
import unittest
from datetime import date, datetime
from decimal import Decimal
from unittest.mock import MagicMock

from util.property_util import PropertyUtil
from dao.customer_service import CustomerService
from dao.account_service import AccountService
from dao.transaction_service import TransactionService
from dao.fraud_detection_service import FraudDetectionService
from dao.report_generator import ReportGenerator
from entity.customer import Customer
from exception.exceptions import (
    DuplicateCustomerError,
    AccountNotFoundError,
    InsufficientBalanceError,
    InvalidTransactionAmountError,
)


class TestServicesAndUtils(unittest.TestCase):

    def test_property_util_reads_connection_string(self):
        with tempfile.NamedTemporaryFile("w", delete=False) as tmp:
            tmp.write(
                "host=.\\SQLEXPRESS\n"
                "database=BankSphereDB\n"
                "driver=ODBC Driver 18 for SQL Server\n"
                "trusted_connection=yes\n"
            )
            tmp_path = tmp.name

        try:
            conn_str = PropertyUtil.get_property_string(tmp_path)

            self.assertIn("host=.\\SQLEXPRESS", conn_str)
            self.assertIn("database=BankSphereDB", conn_str)
            self.assertIn("driver=ODBC Driver 18 for SQL Server", conn_str)
            self.assertIn("trusted_connection=yes", conn_str)

        finally:
            os.remove(tmp_path)

    def test_customer_service_duplicate_check(self):
        mock_conn = MagicMock()
        mock_cursor = MagicMock()
        mock_conn.cursor.return_value = mock_cursor

        mock_cursor.fetchone.return_value = (
            1, "Aarav", "Sharma", "a@test.com", "NID100001"
        )

        service = CustomerService(connection=mock_conn)

        with self.assertRaises(DuplicateCustomerError):
            service.register_customer(
                Customer(
                    first_name="Aarav",
                    last_name="Sharma",
                    email="a@test.com",
                    national_id="NID100001",
                )
            )

    def test_account_not_found(self):
        mock_conn = MagicMock()
        mock_cursor = MagicMock()
        mock_conn.cursor.return_value = mock_cursor
        mock_cursor.fetchone.return_value = None

        service = AccountService(connection=mock_conn)

        with self.assertRaises(AccountNotFoundError):
            service.get_account_by_id(9999)

    def test_transaction_service_deposit_and_withdraw_validation(self):
        mock_conn = MagicMock()
        mock_cursor = MagicMock()
        mock_conn.cursor.return_value = mock_cursor

        account_row = (
            1,
            1,
            "Savings",
            Decimal("1000.00"),
            date(2024, 1, 1),
            "Active",
        )

        # 1. Account lookup for withdrawal.
        # 2. Account lookup for deposit.
        # 3. Account lookup inside update_account.
        # 4. SCOPE_IDENTITY after transaction insertion.
        mock_cursor.fetchone.side_effect = [
            account_row,
            account_row,
            account_row,
            (50,),
        ]

        mock_cursor.rowcount = 1

        tx_service = TransactionService(connection=mock_conn)

        with self.assertRaises(InvalidTransactionAmountError):
            tx_service.deposit(1, -50)

        with self.assertRaises(InsufficientBalanceError):
            tx_service.withdraw(1, 5000)

        tx = tx_service.deposit(1, 250)

        self.assertEqual(tx.amount, Decimal("250"))
        self.assertEqual(tx.transaction_id, 50)

    def test_fraud_detection_and_report_generator(self):
        mock_conn = MagicMock()
        mock_cursor = MagicMock()
        mock_conn.cursor.return_value = mock_cursor

        # 1. Transaction lookup.
        # 2. Transfer velocity count.
        # 3. SCOPE_IDENTITY after fraud flag insertion.
        mock_cursor.fetchone.side_effect = [
            (
                10,
                1,
                "Transfer",
                Decimal("15000.00"),
                datetime(2025, 1, 10, 12, 0, 0),
            ),
            (1,),
            (1,),
        ]

        mock_cursor.fetchall.return_value = [
            (
                1,
                10,
                "High-value transaction",
                datetime(2025, 1, 10, 12, 1, 0),
                False,
            )
        ]

        fraud_service = FraudDetectionService(connection=mock_conn)

        flag = fraud_service.evaluate(10)

        self.assertIsNotNone(flag)
        self.assertIn("High-value transaction", flag.reason)

        mock_cursor.fetchall.return_value = [
            (1, "Aarav", "Sharma", Decimal("12000.00"))
        ]

        reports = ReportGenerator(connection=mock_conn)
        spenders = reports.generate_top_spenders(limit=1)

        self.assertEqual(spenders[0]["customer_name"], "Aarav Sharma")


if __name__ == "__main__":
    unittest.main()
