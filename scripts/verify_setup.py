
from pathlib import Path
import pandas as pd

# Locate the project and data directories
PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data"

# Load CSV files into pandas DataFrames
customers = pd.read_csv(DATA_DIR / "customers.csv")
invoices = pd.read_csv(DATA_DIR / "invoices.csv")
payments = pd.read_csv(DATA_DIR / "payments.csv")

# Display dataset record counts
print("Accounts Receivable Analytics")
print("-" * 40)

print(f"Customers: {len(customers):,}")
print(f"Invoices:  {len(invoices):,}")
print(f"Payments:  {len(payments):,}")

# Preview the customer dataset
print("\nCustomer Data Preview:")
print(customers.head())

print("\nEnvironment setup successful!")
