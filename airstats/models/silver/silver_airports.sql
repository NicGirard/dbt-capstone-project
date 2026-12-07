WITH cte_brz_airports AS (
    SELECT *
    FROM {{ ref("brz_airports") }}
)
SELECT *
FROM cte_brz_airports