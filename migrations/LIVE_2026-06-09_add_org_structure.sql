-- =====================================================================
-- LIVE MIGRATION
--
-- 1) Adds an `archived` column to `location` so locations can be
--    soft-hidden from dropdowns without breaking existing asset links.
-- 2) Archives 8 of the 9 old CAD locations so they no longer appear
--    when adding a new asset (existing assets tied to them keep
--    working). ICT is intentionally left visible.
-- 3) Inserts the new organizational structure from the
--    "Organizational Structure & Abbreviations Guide":
--       - 11 new rows in `location` (CAD umbrella + 10 branches)
--       - 28 new rows in `division` (sub-units tied to each branch)
--
-- Does NOT touch the `fixed_asset` table. Existing asset tags and
-- location links are preserved.
--
-- Companion code change: application/models/Asset_model.php has been
-- updated so getLocation() / getLocationByParishId() filter on archived.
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
--    direct ID lookups (e.g., returnLocationAbbr).
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
-- ICT is intentionally NOT archived - kept visible in the dropdown.
-- Renoir Elliott made this change on 2026-06-09.
UPDATE `location`
SET `archived` = 1, `modified_by` = 'Renoir Elliott'
WHERE `parish_id` = 1
  AND `location_type_id` = 2
  AND `location_abbre` IN
      ('B&PM','CSC@I','CVSS','EXEC-MGMT','Fin.&Accts.','HRM&A','INT-AUD','VIR');

-- ---------------------------------------------------------------------
-- 3) Umbrella location: Court Administration Division
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('CAD', 'Court Administration Division', 1, 2, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 4) ITCB - Information Technology Communication Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('ITCB', 'Information Technology Communication Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('DADBA', 'Director of Application Development and Business Analysis', 'ITCB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 5) CSCPIMB - Client Service Communication/Protocol Service & Info Mgmt Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('CSCPIMB', 'Client Service Communication/Protocol Service & Information Management Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('CSCIO', 'Client Service Communication & Information Office',      'CSCPIMB', @loc_id, 'Renoir Elliott'),
    ('DCSCI', 'Director, Client Service Communication and Information', 'CSCPIMB', @loc_id, 'Renoir Elliott'),
    ('PRO',   'Public Relations Officer',                               'CSCPIMB', @loc_id, 'Renoir Elliott'),
    ('CPO',   'Chief Protocol Officer',                                 'CSCPIMB', @loc_id, 'Renoir Elliott'),
    ('CSC',   'Customer Service Coordinator',                           'CSCPIMB', @loc_id, 'Renoir Elliott'),
    ('REC',   'Reception',                                              'CSCPIMB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 6) IAB - Internal Audit Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('IAB', 'Internal Audit Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('IAUO', 'Internal Audit Unit Office',           'IAB', @loc_id, 'Renoir Elliott'),
    ('OCIA', 'Office of the Chief Internal Auditor', 'IAB', @loc_id, 'Renoir Elliott'),
    ('AM',   'Audit Manager',                        'IAB', @loc_id, 'Renoir Elliott'),
    ('FR',   'Filing Room',                          'IAB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 7) PPB - Public Procurement Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('PPB', 'Public Procurement Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('PO',  'Procurement Office',               'PPB', @loc_id, 'Renoir Elliott'),
    ('DPP', 'Director, Public Procurement',     'PPB', @loc_id, 'Renoir Elliott'),
    ('CR',  'Conference Room',                  'PPB', @loc_id, 'Renoir Elliott'),
    ('FR',  'Filing Room',                      'PPB', @loc_id, 'Renoir Elliott'),
    ('PPA', 'Public Procurement Administrator', 'PPB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 8) HRMDB - Human Resource Management and Development Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('HRMDB', 'Human Resource Management and Development Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('FRR',    'Filing Room and Registry',                                     'HRMDB', @loc_id, 'Renoir Elliott'),
    ('SDHRMD', 'Senior Director, Human Resource Management and Development',   'HRMDB', @loc_id, 'Renoir Elliott'),
    ('DHRMWP', 'Director, Human Resource Management and Workforce Planning',   'HRMDB', @loc_id, 'Renoir Elliott'),
    ('DEROHS', 'Director, Employee Relations, Occupational Health and Safety', 'HRMDB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 9) EM - Executive Management
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('EM', 'Executive Management', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('EO',     'Executive Office',                                            'EM', @loc_id, 'Renoir Elliott'),
    ('RA',     'Receptionist Area',                                           'EM', @loc_id, 'Renoir Elliott'),
    ('LSB',    'Legal Service Branch',                                        'EM', @loc_id, 'Renoir Elliott'),
    ('LUO',    'Legal Unit Office',                                           'EM', @loc_id, 'Renoir Elliott'),
    ('SDLS',   'Senior Director, Legal Services',                             'EM', @loc_id, 'Renoir Elliott'),
    ('SPPPMB', 'Strategic Planning Performance and Project Management Branch','EM', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 10) COMB - Court Operation and Management Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('COMB', 'Court Operation and Management Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('SDCCMB', 'Senior Director Court Operation and Management Branch', 'COMB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 11) BPMS - Building and Property Management Section
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('BPMS', 'Building and Property Management Section', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('SDBPMS', 'Senior Director Building and Property Management Section', 'BPMS', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 12) FAB - Finance and Accounts Branch (no sub-units in document)
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('FAB', 'Finance and Accounts Branch', 1, 2, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 13) AB - Administration Branch (no sub-units in document)
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('AB', 'Administration Branch', 1, 2, 'Renoir Elliott');

COMMIT;

-- =====================================================================
-- Verification (run in phpMyAdmin SQL tab after import):
--
--   -- New locations: expect 11 rows
--   SELECT location_abbre, location_name FROM location
--     WHERE modified_by = 'Renoir Elliott' AND archived = 0
--     ORDER BY location_abbre;
--
--   -- Archived old locations: expect 9 rows
--   SELECT location_abbre, location_name, archived FROM location
--     WHERE parish_id = 1 AND location_type_id = 2 AND archived = 1
--     ORDER BY location_abbre;
--
--   -- New divisions: expect 28 rows
--   SELECT division_abbre, division_name, location_abbre FROM division
--     WHERE modified_by = 'Renoir Elliott'
--     ORDER BY location_abbre, division_abbre;
-- =====================================================================
