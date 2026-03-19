-- SQL: Сводная таблица "Продукты по годам" с итогами
WITH yearly_sales AS (
    SELECT
        p.prod_name,
        t.calendar_year,
        COALESCE(SUM(s.amount_sold), 0) AS total_amount
    FROM sh.products p
    CROSS JOIN (SELECT DISTINCT calendar_year FROM sh.times WHERE calendar_year BETWEEN 2016 AND 2026) t
    LEFT JOIN sh.sales s ON p.prod_id = s.prod_id AND s.time_id IS NOT NULL
    LEFT JOIN sh.times tm ON s.time_id = tm.time_id AND tm.calendar_year = t.calendar_year
    GROUP BY p.prod_name, t.calendar_year
),
pivot_data AS (
    SELECT
        prod_name,
        SUM(total_amount) AS row_total,
        SUM(total_amount) FILTER (WHERE calendar_year = 2016) AS "2016",
        SUM(total_amount) FILTER (WHERE calendar_year = 2017) AS "2017",
        SUM(total_amount) FILTER (WHERE calendar_year = 2018) AS "2018",
        SUM(total_amount) FILTER (WHERE calendar_year = 2019) AS "2019",
        SUM(total_amount) FILTER (WHERE calendar_year = 2020) AS "2020",
        SUM(total_amount) FILTER (WHERE calendar_year = 2021) AS "2021",
        SUM(total_amount) FILTER (WHERE calendar_year = 2022) AS "2022",
        SUM(total_amount) FILTER (WHERE calendar_year = 2023) AS "2023",
        SUM(total_amount) FILTER (WHERE calendar_year = 2024) AS "2024",
        SUM(total_amount) FILTER (WHERE calendar_year = 2025) AS "2025",
        SUM(total_amount) FILTER (WHERE calendar_year = 2026) AS "2026"
    FROM yearly_sales
    GROUP BY prod_name

    UNION ALL

    -- Строка итогов по всем продуктам (итог по столбцам)
    SELECT
        'TOTAL'::text AS prod_name,
        SUM(total_amount) AS row_total,
        SUM(total_amount) FILTER (WHERE calendar_year = 2016),
        SUM(total_amount) FILTER (WHERE calendar_year = 2017),
        SUM(total_amount) FILTER (WHERE calendar_year = 2018),
        SUM(total_amount) FILTER (WHERE calendar_year = 2019),
        SUM(total_amount) FILTER (WHERE calendar_year = 2020),
        SUM(total_amount) FILTER (WHERE calendar_year = 2021),
        SUM(total_amount) FILTER (WHERE calendar_year = 2022),
        SUM(total_amount) FILTER (WHERE calendar_year = 2023),
        SUM(total_amount) FILTER (WHERE calendar_year = 2024),
        SUM(total_amount) FILTER (WHERE calendar_year = 2025),
        SUM(total_amount) FILTER (WHERE calendar_year = 2026)
    FROM yearly_sales
)
-- Сортировка: сначала продукты, в конце — TOTAL
SELECT
    prod_name,
    "2016", "2017", "2018", "2019", "2020",
    "2021", "2022", "2023", "2024", "2025", "2026",
    row_total AS total
FROM pivot_data
ORDER BY
    CASE WHEN prod_name = 'TOTAL' THEN 1 ELSE 0 END,
    prod_name;