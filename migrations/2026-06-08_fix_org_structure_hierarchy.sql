-- =====================================================================
-- Restructure the organizational hierarchy:
--   Branches stay as LOCATIONS (parish=KSA, location_type=CAD).
--   All items listed under a branch in the
--   "Organizational Structure & Abbreviations Guide" become DIVISIONS
--   tied to that branch's location row.
-- Renoir Elliott made this change on 2026-06-08.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) Roll back the previous run: delete the sub-unit/role rows that
--    were wrongly inserted into the location table. Keep only the 10
--    branch locations + the CAD umbrella location.
-- Renoir Elliott made this change on 2026-06-08.
-- ---------------------------------------------------------------------
DELETE FROM `location`
WHERE `modified_by` = 'Renoir Elliott'
  AND `location_abbre` NOT IN
      ('CAD','ITCB','CSCPIMB','IAB','PPB','HRMDB','EM','COMB','BPMS','FAB','AB');

-- ---------------------------------------------------------------------
-- 2) Capture the location_id of each branch so we can use it as the
--    foreign key on the division rows below.
-- Renoir Elliott made this change on 2026-06-08.
-- ---------------------------------------------------------------------
SET @itcb_id    = (SELECT location_id FROM `location` WHERE location_abbre = 'ITCB'    AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @cscpimb_id = (SELECT location_id FROM `location` WHERE location_abbre = 'CSCPIMB' AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @iab_id     = (SELECT location_id FROM `location` WHERE location_abbre = 'IAB'     AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @ppb_id     = (SELECT location_id FROM `location` WHERE location_abbre = 'PPB'     AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @hrmdb_id   = (SELECT location_id FROM `location` WHERE location_abbre = 'HRMDB'   AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @em_id      = (SELECT location_id FROM `location` WHERE location_abbre = 'EM'      AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @comb_id    = (SELECT location_id FROM `location` WHERE location_abbre = 'COMB'    AND modified_by = 'Renoir Elliott' LIMIT 1);
SET @bpms_id    = (SELECT location_id FROM `location` WHERE location_abbre = 'BPMS'    AND modified_by = 'Renoir Elliott' LIMIT 1);

-- (FAB and AB have no sub-units in the document, so no division inserts.)

-- ---------------------------------------------------------------------
-- 3) Insert each sub-unit / role as a DIVISION tied to its branch.
-- Renoir Elliott made this change on 2026-06-08.
-- ---------------------------------------------------------------------
INSERT INTO `division`
    (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`)
VALUES
    -- ITCB sub-units
    ('DADBA',  'Director of Application Development and Business Analysis',   'ITCB',    @itcb_id,    'Renoir Elliott'),

    -- CSCPIMB sub-units
    ('CSCIO',  'Client Service Communication & Information Office',           'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),
    ('DCSCI',  'Director, Client Service Communication and Information',      'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),
    ('PRO',    'Public Relations Officer',                                    'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),
    ('CPO',    'Chief Protocol Officer',                                      'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),
    ('CSC',    'Customer Service Coordinator',                                'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),
    ('REC',    'Reception',                                                   'CSCPIMB', @cscpimb_id, 'Renoir Elliott'),

    -- IAB sub-units
    ('IAUO',   'Internal Audit Unit Office',                                  'IAB',     @iab_id,     'Renoir Elliott'),
    ('OCIA',   'Office of the Chief Internal Auditor',                        'IAB',     @iab_id,     'Renoir Elliott'),
    ('AM',     'Audit Manager',                                               'IAB',     @iab_id,     'Renoir Elliott'),
    ('FR',     'Filing Room',                                                 'IAB',     @iab_id,     'Renoir Elliott'),

    -- PPB sub-units
    ('PO',     'Procurement Office',                                          'PPB',     @ppb_id,     'Renoir Elliott'),
    ('DPP',    'Director, Public Procurement',                                'PPB',     @ppb_id,     'Renoir Elliott'),
    ('CR',     'Conference Room',                                             'PPB',     @ppb_id,     'Renoir Elliott'),
    ('FR',     'Filing Room',                                                 'PPB',     @ppb_id,     'Renoir Elliott'),
    ('PPA',    'Public Procurement Administrator',                            'PPB',     @ppb_id,     'Renoir Elliott'),

    -- HRMDB sub-units
    ('FRR',    'Filing Room and Registry',                                    'HRMDB',   @hrmdb_id,   'Renoir Elliott'),
    ('SDHRMD', 'Senior Director, Human Resource Management and Development',  'HRMDB',   @hrmdb_id,   'Renoir Elliott'),
    ('DHRMWP', 'Director, Human Resource Management and Workforce Planning',  'HRMDB',   @hrmdb_id,   'Renoir Elliott'),
    ('DEROHS', 'Director, Employee Relations, Occupational Health and Safety','HRMDB',   @hrmdb_id,   'Renoir Elliott'),

    -- EM sub-units (Executive Office, Legal Service Branch, SPPPMB and their nested items)
    ('EO',     'Executive Office',                                            'EM',      @em_id,      'Renoir Elliott'),
    ('RA',     'Receptionist Area',                                           'EM',      @em_id,      'Renoir Elliott'),
    ('LSB',    'Legal Service Branch',                                        'EM',      @em_id,      'Renoir Elliott'),
    ('LUO',    'Legal Unit Office',                                           'EM',      @em_id,      'Renoir Elliott'),
    ('SDLS',   'Senior Director, Legal Services',                             'EM',      @em_id,      'Renoir Elliott'),
    ('SPPPMB', 'Strategic Planning Performance and Project Management Branch','EM',      @em_id,      'Renoir Elliott'),

    -- COMB sub-units
    ('SDCCMB', 'Senior Director Court Operation and Management Branch',       'COMB',    @comb_id,    'Renoir Elliott'),

    -- BPMS sub-units
    ('SDBPMS', 'Senior Director Building and Property Management Section',    'BPMS',    @bpms_id,    'Renoir Elliott');

    -- FAB: no sub-units listed in the document.
    -- AB:  no sub-units listed in the document.

-- =====================================================================
-- Verification queries (paste into phpMyAdmin SQL tab after the import):
--
--   -- All 10 branch locations should be present:
--   SELECT location_abbre, location_name FROM location
--     WHERE modified_by = 'Renoir Elliott'
--     ORDER BY location_abbre;
--   -- Expected: 11 rows (10 branches + CAD umbrella).
--
--   -- Divisions tied to HRMDB should match the document:
--   SELECT division_abbre, division_name FROM division
--     WHERE location_abbre = 'HRMDB'
--     ORDER BY division_abbre;
--   -- Expected: 4 rows (DEROHS, DHRMWP, FRR, SDHRMD).
-- =====================================================================
