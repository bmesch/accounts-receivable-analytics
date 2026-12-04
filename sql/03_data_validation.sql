
-- Verify imported record counts

SELECT
    'customers' AS table_name,
    COUNT(*) AS record_count
FROM public.customers

UNION ALL

SELECT
    'invoices',
    COUNT(*)
FROM public.invoices

UNION ALL

SELECT
    'payments',
    COUNT(*)
FROM public.payments;


-- Check for duplicate identifiers

SELECT
    'customers' AS table_name,
    COUNT(*) - COUNT(DISTINCT customer_id)
        AS duplicate_ids
FROM public.customers

UNION ALL

SELECT
    'invoices',
    COUNT(*) - COUNT(DISTINCT invoice_id)
FROM public.invoices

UNION ALL

SELECT
    'payments',
    COUNT(*) - COUNT(DISTINCT payment_id)
FROM public.payments;


-- Find invoices without a matching customer

SELECT
    i.invoice_id,
    i.customer_id
FROM public.invoices AS i
LEFT JOIN public.customers AS c
    ON i.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Find payments without a matching invoice

SELECT
    p.payment_id,
    p.invoice_id
FROM public.payments AS p
LEFT JOIN public.invoices AS i
    ON p.invoice_id = i.invoice_id
WHERE i.invoice_id IS NULL;


-- Find invoices with invalid due dates

SELECT *
FROM public.invoices
WHERE due_date < invoice_date;

-- Find payments dated before their associated invoices

SELECT
    p.payment_id,
    p.invoice_id,
    p.payment_date,
    i.invoice_date
FROM public.payments AS p
INNER JOIN public.invoices AS i
    ON p.invoice_id = i.invoice_id
WHERE p.payment_date < i.invoice_date;



-- Identify invoices where total payments
-- exceed the original invoice amount

SELECT
    i.invoice_id,
    i.invoice_amount,
    SUM(p.payment_amount) AS total_paid,
    SUM(p.payment_amount) - i.invoice_amount
        AS overpayment_amount
FROM public.invoices AS i
INNER JOIN public.payments AS p
    ON i.invoice_id = p.invoice_id
GROUP BY
    i.invoice_id,
    i.invoice_amount
HAVING SUM(p.payment_amount) > i.invoice_amount;
