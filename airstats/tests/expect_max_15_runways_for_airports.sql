--This test checks for a maximum of 15 opened runways for each airport.
SELECT a.airport_ident, a.airport_name,
    COUNT(*) as nb_runways
FROM {{ref("silver_airports")}} a
    LEFT JOIN {{ref("silver_runways")}} r ON r.airport_ident = a.airport_ident
WHERE r.runway_id IS NOT NULL
    AND r.runway_closed  = TRUE
GROUP BY a.airport_ident, a.airport_name
HAVING COUNT(*) > 15