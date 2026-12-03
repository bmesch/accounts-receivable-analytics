# Accounts Receivable Analytics — Starter Data

All records are synthetic, in USD. Snapshot: 2026-11-30. No real company data.

- customers.csv: one row per customer; customer_id is unique.
- invoices.csv: one row per invoice; invoice_id is unique; customer_id references customers.
- payments.csv: one row per payment; payment_id is unique; invoice_id references invoices. Invoices may have zero, one or multiple payments.

Goal: calculate outstanding receivables, aging, overdue balances, payment trends and customer risk indicators. Payment terms are reflected in due_date. Outstanding = invoice amount minus payments received by snapshot date. Aging applies only to positive outstanding balances.

The files are clean starter data; no credits, write-offs, currency conversions or disputed invoices are modeled.
