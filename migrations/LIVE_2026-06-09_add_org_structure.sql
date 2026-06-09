-- =====================================================================
-- LIVE MIGRATION: Add organizational structure abbreviations.
--
-- End state:
--   * 11 new rows in `location` (parish_id=1 Kingston & St. Andrew,
--     location_type_id=2 Court Administration Division):
--       CAD (umbrella) + 10 branches: ITCB, CSCPIMB, IAB, PPB, HRMDB,
--       EM, COMB, BPMS, FAB, AB
--   * Sub-units/roles from the "Organizational Structure &
--     Abbreviations Guide" inserted into `division`, each tied to its
--     branch's location_id.
--
-- Does NOT touch the `fixed_asset` table. Existing asset tags are
-- unaffected.
--
-- Renoir Elliott made this change on 2026-06-09.
-- =====================================================================

START TRANSACTION;

-- ---------------------------------------------------------------------
-- 1) Umbrella location: Court Administration Division
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('CAD', 'Court Administration Division', 1, 2, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 2) ITCB - Information Technology Communication Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('ITCB', 'Information Technology Communication Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('DADBA', 'Director of Application Development and Business Analysis', 'ITCB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 3) CSCPIMB - Client Service Communication/Protocol Service & Info Mgmt Branch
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
-- 4) IAB - Internal Audit Branch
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
-- 5) PPB - Public Procurement Branch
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
-- 6) HRMDB - Human Resource Management and Development Branch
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
-- 7) EM - Executive Management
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
-- 8) COMB - Court Operation and Management Branch
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('COMB', 'Court Operation and Management Branch', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('SDCCMB', 'Senior Director Court Operation and Management Branch', 'COMB', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 9) BPMS - Building and Property Management Section
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('BPMS', 'Building and Property Management Section', 1, 2, 'Renoir Elliott');
SET @loc_id = LAST_INSERT_ID();
INSERT INTO `division` (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`) VALUES
    ('SDBPMS', 'Senior Director Building and Property Management Section', 'BPMS', @loc_id, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 10) FAB - Finance and Accounts Branch (no sub-units in document)
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('FAB', 'Finance and Accounts Branch', 1, 2, 'Renoir Elliott');

-- ---------------------------------------------------------------------
-- 11) AB - Administration Branch (no sub-units in document)
-- Renoir Elliott made this change on 2026-06-09.
-- ---------------------------------------------------------------------
INSERT INTO `location` (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES ('AB', 'Administration Branch', 1, 2, 'Renoir Elliott');

COMMIT;

-- =====================================================================
-- Verification (run in phpMyAdmin SQL tab after import):
--   SELECT location_abbre, location_name FROM location
--     WHERE modified_by = 'Renoir Elliott' ORDER BY location_abbre;
--   -- Expect 11 rows.
--
--   SELECT division_abbre, division_name FROM division
--     WHERE modified_by = 'Renoir Elliott' ORDER BY location_abbre, division_abbre;
--   -- Expect 28 rows.
-- =====================================================================
