WITH cte_silver_runways AS (
    SELECT *
    FROM {{ ref("brz_runways") }}
)
SELECT 
    runway_id,
    airport_ident,
    runway_length_ft,
    runway_width_ft,
    CASE 
        WHEN runway_surface IS NULL OR runway_surface = '' THEN '__UNKNOWN__'
        ELSE runway_surface
    END AS runway_surface,
    CAST(
        CASE WHEN runway_lighted = 1 THEN TRUE
            WHEN runway_lighted = 0 THEN FALSE
            ELSE runway_lighted
        END AS BOOLEAN
    ) AS runway_lighted,
    CAST(
        CASE 
            WHEN runway_closed = 1 THEN TRUE
            WHEN runway_closed = 0 THEN FALSE
            ELSE NULL
        END AS BOOLEAN
    ) AS runway_closed
FROM cte_silver_runways