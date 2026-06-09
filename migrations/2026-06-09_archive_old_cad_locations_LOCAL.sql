-- =====================================================================
-- LOCAL TEST MIGRATION
--
-- Your local DB already has the new org structure (from the three
-- earlier scripts). This script just adds the archiving piece:
--   1) Adds an `archived` column to `location`.
--   2) Sets archived = 1 on the 9 old CAD locations so they disappear
--      from the Add Asset Location dropdown.
--
-- Companion code change (already applied locally):
--   application/models/Asset_model.php - getLocation() and
--   getLocationByParishId() now filter on archived.
--
-- Renoir Elliott made this change on 2026-06-09.
-- =====================================================================

START TRANSACTION;

-- ---------------------------------------------------------------------
-- 1) Add `archived` column to the location table.
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
ALTER TABLE `location`
    ADD COLUMN `archived` TINYINT(1) NOT NULL DEFAULT 0
    AFTER `location_type_id`;

-- ---------------------------------------------------------------------
-- 2) Archive the old CAD locations so they disappear from the dropdown.
--    Existing assets pointing at these location_ids still resolve via
--    direct ID lookups (e.g. returnLocationAbbr).
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
UPDATE `location`
SET `archived` = 1, `modified_by` = 'Renoir Elliott'
WHERE `parish_id` = 1
  AND `location_type_id` = 2
  AND `location_abbre` IN
      ('B&PM','CSC@I','CVSS','EXEC-MGMT','Fin.&Accts.','HRM&A','ICT','INT-AUD','VIR');

COMMIT;

-- =====================================================================
-- Verification:
--
--   -- Should return 9 rows (the archived old locations):
--   SELECT location_abbre, location_name, archived FROM location
--     WHERE parish_id = 1 AND location_type_id = 2 AND archived = 1
--     ORDER BY location_abbre;
-- =====================================================================
