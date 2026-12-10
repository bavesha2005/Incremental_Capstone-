# BankSphere – Digital Banking Platform (Python & SQL Server)

A complete, layered, console-based banking application built in Python. This project fulfills the BankSphere case study requirements across Sprints 1 to 4, featuring a robust object-oriented domain model, database persistence via Microsoft SQL Server, custom exception handling, and a comprehensive unit test suite.

## Features

- **Customer & Account Management:** Full CRUD operations for customers, and the ability to open, update, or close Savings and Checking accounts.
- **Transaction Processing:** Real-time balance validation for deposits, withdrawals, and transfers. Supports overdraft limits for Checking accounts and monthly interest for Savings accounts.
- **Card Management:** Issue, block, and authorize payment cards.
- **Fraud Detection:** Automated flagging of suspicious patterns (e.g., high-value transactions, rapid velocity of transfers) for manual review.
- **Reporting:** Generate account statements, monthly transaction volume reports, and top-spender analytics.
- **Robust Architecture:** Strictly follows the layered architecture (Entity, DAO, Exception, Util, Main).

## Project Structure

```text
BankSphere/
│
├── config/                  # Configuration files
│   └── db.properties        # Database connection settings
│
├── dao/                     # Data Access Objects (Service Layer)
│   ├── interfaces.py        # Abstract base classes for services
│   ├── customer_service.py
│   ├── account_service.py
│   ├── transaction_service.py
│   ├── card_service.py
│   ├── fraud_detection_service.py
│   ├── database_context.py
│   └── report_generator.py
│
├── entity/                  # Domain Models (OOP)
│   ├── customer.py
│   ├── account.py
│   ├── transaction.py
│   ├── card.py
│   ├── branch.py
│   └── fraud_flag.py
│
├── exception/               # Custom Exceptions
│   └── exceptions.py
│
├── main/                    # Application Entry Point
│   └── main_module.py       # Menu-driven console UI
│
├── sql/                     # Database Scripts
│   └── BankSphere_Sprint1.sql
│
├── tests/                   # Unit Tests
│   ├── test_entities.py
│   └── test_services_and_utils.py
│
├── util/                    # Utilities
│   ├── property_util.py     # Reads db.properties
│   └── db_connection.py     # Manages pyodbc connections
│
├── requirements.txt
└── .gitignore