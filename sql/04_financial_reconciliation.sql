
-- ==================================================
-- Purpose: Reconcile PostgreSQL financial totals
-- against Python EDA results
-- Reporting snapshot: November 30, 2026
-- ==================================================

WITH invoice_totals AS (
    SELECT
        SUM(invoice_amount) AS total_invoiced
    FROM public.invoices
    WHERE invoice_date <= DATE '2026-11-30'
),

payment_totals AS (
    SELECT
        SUM(p.payment_amount) AS total_collected
    FROM public.payments AS p
    INNER JOIN public.invoices AS i
        ON p.invoice_id = i.invoice_id
    WHERE p.payment_date <= DATE '2026-11-30'
      AND i.invoice_date <= DATE '2026-11-30'
)

SELECT
    i.total_invoiced,

    COALESCE(p.total_collected, 0)
        AS total_collected,

    i.total_invoiced -
        COALESCE(p.total_collected, 0)
        AS outstanding_ar,

    ROUND(
        COALESCE(p.total_collected, 0)
        / NULLIF(i.total_invoiced, 0) * 100,
        2
    ) AS collection_rate

FROM invoice_totals AS i
CROSS JOIN payment_totals AS p;
