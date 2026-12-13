-- 1. Create RFM customer segmentation view

CREATE OR REPLACE VIEW customer_rfm AS

WITH rfm_metrics AS (
    SELECT
        customer_id,

        (SELECT MAX(invoice_date)::DATE + 1
         FROM online_retail_sales)
         - MAX(invoice_date)::DATE AS recency,

        COUNT(DISTINCT invoice_no) AS frequency,

        ROUND(SUM(total_sales), 2) AS monetary

    FROM online_retail_sales
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
),

rfm_scores AS (
    SELECT
        *,

        NTILE(5) OVER (
            ORDER BY recency DESC, customer_id
        ) AS r_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC, customer_id
        ) AS f_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC, customer_id
        ) AS m_score

    FROM rfm_metrics
)

SELECT
    *,

    CONCAT(r_score, f_score, m_score) AS rfm_score,

    CASE
        WHEN r_score >= 4
            AND f_score >= 4
            AND m_score >= 4
            THEN 'Champions'

        WHEN r_score <= 2
            AND f_score >= 3
            THEN 'At Risk'

        WHEN r_score <= 2
            AND f_score <= 2
            THEN 'Lost Customers'

        WHEN f_score >= 4
            THEN 'Loyal Customers'

        WHEN r_score >= 4
            AND frequency = 1
            THEN 'New Customers'

        WHEN r_score >= 3
            AND f_score >= 2
            THEN 'Potential Loyalists'

        ELSE 'Needs Attention'

    END AS customer_segment

FROM rfm_scores;


-- 2. Preview RFM segmentation

SELECT *
FROM customer_rfm
ORDER BY monetary DESC
LIMIT 20;


-- 3. Customer segment performance

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (), 2
    ) AS customer_percentage,

    ROUND(AVG(recency), 2) AS average_recency,

    ROUND(AVG(frequency), 2) AS average_frequency,

    ROUND(AVG(monetary), 2) AS average_spending,

    ROUND(SUM(monetary), 2) AS total_revenue

FROM customer_rfm
GROUP BY customer_segment
ORDER BY total_revenue DESC;