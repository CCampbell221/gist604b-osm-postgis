
-- Query 4: Railway Density by County
-- Hawaii OSM PostGIS Analysis

WITH county_metrics AS (
    SELECT
        aa.name AS county_name,
        COALESCE(
            SUM(
                ST_Length(
                    ST_Intersection(r.geom, aa.geom)::geography
                )
            ) / 1000,
            0
        ) AS total_rail_length_km,
        ST_Area(aa.geom::geography) / 1000000
            AS county_area_sq_km,
        aa.geom
    FROM public.adminareas_a AS aa
    LEFT JOIN public.railways AS r
        ON ST_Intersects(aa.geom, r.geom)
    WHERE aa.fclass = 'admin_level6'
    GROUP BY aa.name, aa.geom
)

SELECT
    county_name,
    total_rail_length_km,
    county_area_sq_km,
    total_rail_length_km /
        NULLIF(county_area_sq_km, 0)
        AS rail_density_km_per_sq_km,
    geom
FROM county_metrics
ORDER BY rail_density_km_per_sq_km DESC;
