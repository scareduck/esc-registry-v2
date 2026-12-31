-- Read-only check after migrate_droplet_to_current.sql.
--   sudo mariadb escr2 < sql/verify_migration.sql

-- Tables not yet utf8mb4_unicode_ci (expect: empty)
SELECT table_name, table_collation
FROM information_schema.tables
WHERE table_schema = DATABASE() AND table_collation <> 'utf8mb4_unicode_ci';

-- State foreign keys (expect: 4 rows)
SELECT constraint_name, table_name
FROM information_schema.referential_constraints
WHERE constraint_schema = DATABASE() AND constraint_name LIKE '%state%';
