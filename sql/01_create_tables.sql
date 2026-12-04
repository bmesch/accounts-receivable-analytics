
-- ==================================================
-- Accounts Receivable & Financial Performance Analytics
-- Author: Brooke Ashley Mesch
-- Purpose: Create relational database schema
-- ==================================================

BEGIN;

-- 1. Customers table
CREATE TABLE public.customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT NOT NULL,
    industry TEXT NOT NULL,
    region TEXT NOT NULL,
    payment_terms_days INTEGER NOT NULL,

    CONSTRAINT valid_payment_terms
        CHECK (payment_terms_days > 0)
);

-- 2. Invoices table
CREATE TABLE public.invoices (
    invoice_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_amount NUMERIC(14, 2) NOT NULL,

    CONSTRAINT fk_invoice_customer
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),

    CONSTRAINT positive_invoice_amount
        CHECK (invoice_amount > 0),

    CONSTRAINT valid_due_date
        CHECK (due_date >= invoice_date)
);

-- 3. Payments table
CREATE TABLE public.payments (
    payment_id TEXT PRIMARY KEY,
    invoice_id TEXT NOT NULL,
    payment_date DATE NOT NULL,
    payment_amount NUMERIC(14, 2) NOT NULL,

    CONSTRAINT fk_payment_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices(invoice_id),

    CONSTRAINT positive_payment_amount
        CHECK (payment_amount > 0)
);

-- 4. Secure tables
ALTER TABLE public.customers
    ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.invoices
    ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.payments
    ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE
    public.customers,
    public.invoices,
    public.payments
FROM anon, authenticated;

COMMIT;