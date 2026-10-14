-- Read-only diagnostic: rows whose country_code/state_code pair has no match
-- in `states` (or states.country_code with no match in `countries`).  Any rows
-- returned here will make the foreign key re-add in
-- migrate_droplet_to_current.sql fail.
--
--   mysql escr2 < sql/check_state_fk_orphans.sql

SELECT 'states' AS tbl, s.country_code, s.state_code, COUNT(*) AS n
FROM states s LEFT JOIN countries c ON c.country_code = s.country_code
WHERE c.country_code IS NULL
GROUP BY s.country_code, s.state_code;

SELECT 'litters' AS tbl, t.country_code, t.state_code, COUNT(*) AS n
FROM litters t LEFT JOIN states s ON s.country_code = t.country_code AND s.state_code = t.state_code
WHERE t.country_code IS NOT NULL AND t.state_code IS NOT NULL AND s.state_code IS NULL
GROUP BY t.country_code, t.state_code;

SELECT 'breedings' AS tbl, t.country_code, t.state_code, COUNT(*) AS n
FROM breedings t LEFT JOIN states s ON s.country_code = t.country_code AND s.state_code = t.state_code
WHERE t.country_code IS NOT NULL AND t.state_code IS NOT NULL AND s.state_code IS NULL
GROUP BY t.country_code, t.state_code;

SELECT 'postal_addresses' AS tbl, t.country_code, t.state_code, COUNT(*) AS n
FROM postal_addresses t LEFT JOIN states s ON s.country_code = t.country_code AND s.state_code = t.state_code
WHERE t.country_code IS NOT NULL AND t.state_code IS NOT NULL AND s.state_code IS NULL
GROUP BY t.country_code, t.state_code;

SELECT 'user_requests' AS tbl, t.country_code, t.state_code, COUNT(*) AS n
FROM user_requests t LEFT JOIN states s ON s.country_code = t.country_code AND s.state_code = t.state_code
WHERE t.country_code IS NOT NULL AND t.state_code IS NOT NULL AND s.state_code IS NULL
GROUP BY t.country_code, t.state_code;
