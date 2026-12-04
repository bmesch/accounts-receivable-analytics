
-- ==================================================
-- Purpose: Create indexes to optimize analytical queries
-- ==================================================

-- Improve customer-to-invoice joins
CREATE INDEX IF NOT EXISTS idx_invoices_customer_id
ON public.invoices(customer_id);

-- Improve invoice-to-payment joins
CREATE INDEX IF NOT EXISTS idx_payments_invoice_id
ON public.payments(invoice_id);

-- Improve invoice date filtering
CREATE INDEX IF NOT EXISTS idx_invoices_invoice_date
ON public.invoices(invoice_date);

-- Improve aging analysis
CREATE INDEX IF NOT EXISTS idx_invoices_due_date
ON public.invoices(due_date);

-- Improve payment trend analysis
CREATE INDEX IF NOT EXISTS idx_payments_payment_date
ON public.payments(payment_date);