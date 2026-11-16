
-- Query 2: Park Area by County - Hawaii

SELECT
    aa.name AS county_name,
    COALESCE(
        SUM(
            ST_Area(
                ST_Intersection(l.geom, aa.geom)::geography
            )
        ) / 1000000,
        0
    ) AS park_area_sq_km,
    aa.geom
FROM public.adminareas_a AS aa
LEFT JOIN public.landuse_a AS l
    ON l.fclass = 'park'
    AND ST_Intersects(l.geom, aa.geom)
WHERE aa.fclass = 'admin_level6'
GROUP BY aa.name, aa.geom
ORDER BY park_area_sq_km DESC;
