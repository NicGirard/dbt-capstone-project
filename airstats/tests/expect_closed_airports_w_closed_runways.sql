{{
    config(
        severity='warn'
    )
}}
-- This test checks for all closed airports, if runways are also marked as closed.
SELECT a.airport_ident, a.airport_name,
    COUNT(*) as nb_runways,
    SUM(CASE WHEN RUNWAY_CLOSED = FALSE THEN 1 ELSE 0 END) as nb_closed_runways
FROM {{ref("silver_airports")}} a
    LEFT JOIN {{ref("silver_runways")}} r ON r.airport_ident = a.airport_ident
WHERE a.airport_type = 'closed'
    AND r.airport_ident IS NOT NULL
GROUP BY a.airport_ident, a.airport_name
HAVING nb_runways != nb_closed_runways