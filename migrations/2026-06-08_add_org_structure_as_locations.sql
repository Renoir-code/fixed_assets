-- =====================================================================
-- Add organizational structure branches and sub-units/roles as LOCATIONS
-- (under Parish = Kingston & St. Andrew, Location Type = Court
-- Administration Division) so they appear in the Location dropdown
-- on the Add Asset form.
-- Renoir Elliott made this change on 2026-06-08.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Roll back the previous attempt that inserted these as divisions under
-- the CAD location. We're moving them to the location table instead.
-- Renoir Elliott made this change on 2026-06-08.
-- ---------------------------------------------------------------------
DELETE FROM `division`
WHERE `location_abbre` = 'CAD'
  AND `modified_by` = 'Renoir Elliott';

-- ---------------------------------------------------------------------
-- Insert each branch and sub-unit/role from the
-- "Organizational Structure & Abbreviations Guide" as a location row.
-- parish_id = 1 (Kingston & St. Andrew)
-- location_type_id = 2 (Court Administration Division)
-- The pre-existing 'CAD | Court Administration Division' location is
-- left in place as the umbrella location.
-- Renoir Elliott made this change on 2026-06-08.
-- ---------------------------------------------------------------------
INSERT INTO `location`
    (`location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES
    -- Information Technology Communication Branch
    ('ITCB',   'Information Technology Communication Branch',                                  1, 2, 'Renoir Elliott'),
    ('DADBA',  'Director of Application Development and Business Analysis',                    1, 2, 'Renoir Elliott'),

    -- Client Service Communication/Protocol Service & Information Management Branch
    ('CSCPIMB','Client Service Communication/Protocol Service & Information Management Branch',1, 2, 'Renoir Elliott'),
    ('CSCIO',  'Client Service Communication & Information Office',                            1, 2, 'Renoir Elliott'),
    ('DCSCI',  'Director, Client Service Communication and Information',                       1, 2, 'Renoir Elliott'),
    ('PRO',    'Public Relations Officer',                                                     1, 2, 'Renoir Elliott'),
    ('CPO',    'Chief Protocol Officer',                                                       1, 2, 'Renoir Elliott'),
    ('CSC',    'Customer Service Coordinator',                                                 1, 2, 'Renoir Elliott'),
    ('REC',    'Reception',                                                                    1, 2, 'Renoir Elliott'),

    -- Internal Audit Branch
    ('IAB',    'Internal Audit Branch',                                                        1, 2, 'Renoir Elliott'),
    ('IAUO',   'Internal Audit Unit Office',                                                   1, 2, 'Renoir Elliott'),
    ('OCIA',   'Office of the Chief Internal Auditor',                                         1, 2, 'Renoir Elliott'),
    ('AM',     'Audit Manager',                                                                1, 2, 'Renoir Elliott'),
    ('FR',     'Filing Room',                                                                  1, 2, 'Renoir Elliott'),

    -- Public Procurement Branch (Filing Room - FR - already inserted above)
    ('PPB',    'Public Procurement Branch',                                                    1, 2, 'Renoir Elliott'),
    ('PO',     'Procurement Office',                                                           1, 2, 'Renoir Elliott'),
    ('DPP',    'Director, Public Procurement',                                                 1, 2, 'Renoir Elliott'),
    ('CR',     'Conference Room',                                                              1, 2, 'Renoir Elliott'),
    ('PPA',    'Public Procurement Administrator',                                             1, 2, 'Renoir Elliott'),

    -- Human Resource Management and Development Branch
    ('HRMDB',  'Human Resource Management and Development Branch',                             1, 2, 'Renoir Elliott'),
    ('FRR',    'Filing Room and Registry',                                                     1, 2, 'Renoir Elliott'),
    ('SDHRMD', 'Senior Director, Human Resource Management and Development',                   1, 2, 'Renoir Elliott'),
    ('DHRMWP', 'Director, Human Resource Management and Workforce Planning',                   1, 2, 'Renoir Elliott'),
    ('DEROHS', 'Director, Employee Relations, Occupational Health and Safety',                 1, 2, 'Renoir Elliott'),

    -- Executive Management
    ('EM',     'Executive Management',                                                         1, 2, 'Renoir Elliott'),
    ('EO',     'Executive Office',                                                             1, 2, 'Renoir Elliott'),
    ('RA',     'Receptionist Area',                                                            1, 2, 'Renoir Elliott'),
    ('LSB',    'Legal Service Branch',                                                         1, 2, 'Renoir Elliott'),
    ('LUO',    'Legal Unit Office',                                                            1, 2, 'Renoir Elliott'),
    ('SDLS',   'Senior Director, Legal Services',                                              1, 2, 'Renoir Elliott'),
    ('SPPPMB', 'Strategic Planning Performance and Project Management Branch',                 1, 2, 'Renoir Elliott'),

    -- Court Operation and Management Branch
    ('COMB',   'Court Operation and Management Branch',                                        1, 2, 'Renoir Elliott'),
    ('SDCCMB', 'Senior Director Court Operation and Management Branch',                        1, 2, 'Renoir Elliott'),

    -- Building and Property Management Section
    ('BPMS',   'Building and Property Management Section',                                     1, 2, 'Renoir Elliott'),
    ('SDBPMS', 'Senior Director Building and Property Management Section',                     1, 2, 'Renoir Elliott'),

    -- Finance and Accounts Branch (no sub-units)
    ('FAB',    'Finance and Accounts Branch',                                                  1, 2, 'Renoir Elliott'),

    -- Administration Branch (no sub-units)
    ('AB',     'Administration Branch',                                                        1, 2, 'Renoir Elliott');

-- =====================================================================
-- Verification:
--   SELECT location_abbre, location_name FROM location
--     WHERE modified_by = 'Renoir Elliott' ORDER BY location_abbre;
-- Expected: 36 new rows.
-- =====================================================================
