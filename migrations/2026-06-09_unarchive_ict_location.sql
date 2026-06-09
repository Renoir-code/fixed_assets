-- =====================================================================
-- Un-archive the old ICT location so it reappears in the Add Asset
-- Location dropdown. Its divisions were never deleted - they're still
-- in the database tied to ICT's location_id - so they'll show up
-- automatically once the location is visible again.
--
-- Renoir Elliott made this change on 2026-06-09.
-- =====================================================================

UPDATE `location`
SET `archived` = 0, `modified_by` = 'Renoir Elliott'
WHERE `parish_id` = 1
  AND `location_type_id` = 2
  AND `location_abbre` = 'ICT';

-- Verification:
--   SELECT location_id, location_abbre, location_name, archived
--     FROM location WHERE location_abbre = 'ICT';
--   -- archived should be 0.
--
--   SELECT division_abbre, division_name FROM division
--     WHERE location_id = (SELECT location_id FROM location
--                          WHERE location_abbre = 'ICT'
--                            AND parish_id = 1 AND location_type_id = 2
--                          LIMIT 1)
--     ORDER BY division_name;
--   -- Should list the divisions originally tied to ICT.
