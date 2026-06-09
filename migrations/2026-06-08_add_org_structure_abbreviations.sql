-- =====================================================================
-- Add organizational structure abbreviations under Court Administration
-- Division as new divisions used by the "Add Asset" form.
-- Renoir Elliott made this change on 2026-06-08.
-- =====================================================================

-- 1) Add the parent location "Court Administration Division" (CAD)
--    under location_type_id = 2 (Court Administration Division type),
--    parish_id = 1 (Kingston / HQ parish used by other CAD locations).
--    Renoir Elliott made this change on 2026-06-08.
SET @new_loc_id = (SELECT IFNULL(MAX(location_id), 0) + 1 FROM location);

INSERT INTO `location`
    (`location_id`, `location_abbre`, `location_name`, `parish_id`, `location_type_id`, `modified_by`)
VALUES
    (@new_loc_id, 'CAD', 'Court Administration Division', 1, 2, 'Renoir Elliott');

-- 2) Insert every branch + sub-unit/role from the
--    "Organizational Structure & Abbreviations Guide" as divisions
--    under the new CAD location.
--    Renoir Elliott made this change on 2026-06-08.
INSERT INTO `division`
    (`division_abbre`, `division_name`, `location_abbre`, `location_id`, `modified_by`)
VALUES
    -- Information Technology Communication Branch
    ('ITCB',   'Information Technology Communication Branch',                                 'CAD', @new_loc_id, 'Renoir Elliott'),
    ('DADBA',  'Director of Application Development and Business Analysis',                   'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Client Service Communication/Protocol Service & Information Management Branch
    ('CSCPIMB','Client Service Communication/Protocol Service & Information Management Branch','CAD', @new_loc_id, 'Renoir Elliott'),
    ('CSCIO',  'Client Service Communication & Information Office',                           'CAD', @new_loc_id, 'Renoir Elliott'),
    ('DCSCI',  'Director, Client Service Communication and Information',                      'CAD', @new_loc_id, 'Renoir Elliott'),
    ('PRO',    'Public Relations Officer',                                                    'CAD', @new_loc_id, 'Renoir Elliott'),
    ('CPO',    'Chief Protocol Officer',                                                      'CAD', @new_loc_id, 'Renoir Elliott'),
    ('CSC',    'Customer Service Coordinator',                                                'CAD', @new_loc_id, 'Renoir Elliott'),
    ('REC',    'Reception',                                                                   'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Internal Audit Branch
    ('IAB',    'Internal Audit Branch',                                                       'CAD', @new_loc_id, 'Renoir Elliott'),
    ('IAUO',   'Internal Audit Unit Office',                                                  'CAD', @new_loc_id, 'Renoir Elliott'),
    ('OCIA',   'Office of the Chief Internal Auditor',                                        'CAD', @new_loc_id, 'Renoir Elliott'),
    ('AM',     'Audit Manager',                                                               'CAD', @new_loc_id, 'Renoir Elliott'),
    ('FR',     'Filing Room',                                                                 'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Public Procurement Branch (FR omitted - already inserted above)
    ('PPB',    'Public Procurement Branch',                                                   'CAD', @new_loc_id, 'Renoir Elliott'),
    ('PO',     'Procurement Office',                                                          'CAD', @new_loc_id, 'Renoir Elliott'),
    ('DPP',    'Director, Public Procurement',                                                'CAD', @new_loc_id, 'Renoir Elliott'),
    ('CR',     'Conference Room',                                                             'CAD', @new_loc_id, 'Renoir Elliott'),
    ('PPA',    'Public Procurement Administrator',                                            'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Human Resource Management and Development Branch
    ('HRMDB',  'Human Resource Management and Development Branch',                            'CAD', @new_loc_id, 'Renoir Elliott'),
    ('FRR',    'Filing Room and Registry',                                                    'CAD', @new_loc_id, 'Renoir Elliott'),
    ('SDHRMD', 'Senior Director, Human Resource Management and Development',                  'CAD', @new_loc_id, 'Renoir Elliott'),
    ('DHRMWP', 'Director, Human Resource Management and Workforce Planning',                  'CAD', @new_loc_id, 'Renoir Elliott'),
    ('DEROHS', 'Director, Employee Relations, Occupational Health and Safety',                'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Executive Management
    ('EM',     'Executive Management',                                                        'CAD', @new_loc_id, 'Renoir Elliott'),
    ('EO',     'Executive Office',                                                            'CAD', @new_loc_id, 'Renoir Elliott'),
    ('RA',     'Receptionist Area',                                                           'CAD', @new_loc_id, 'Renoir Elliott'),
    ('LSB',    'Legal Service Branch',                                                        'CAD', @new_loc_id, 'Renoir Elliott'),
    ('LUO',    'Legal Unit Office',                                                           'CAD', @new_loc_id, 'Renoir Elliott'),
    ('SDLS',   'Senior Director, Legal Services',                                             'CAD', @new_loc_id, 'Renoir Elliott'),
    ('SPPPMB', 'Strategic Planning Performance and Project Management Branch',                'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Court Operation and Management Branch
    ('COMB',   'Court Operation and Management Branch',                                       'CAD', @new_loc_id, 'Renoir Elliott'),
    ('SDCCMB', 'Senior Director Court Operation and Management Branch',                       'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Building and Property Management Section
    ('BPMS',   'Building and Property Management Section',                                    'CAD', @new_loc_id, 'Renoir Elliott'),
    ('SDBPMS', 'Senior Director Building and Property Management Section',                    'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Finance and Accounts Branch (no sub-units)
    ('FAB',    'Finance and Accounts Branch',                                                 'CAD', @new_loc_id, 'Renoir Elliott'),

    -- Administration Branch (no sub-units)
    ('AB',     'Administration Branch',                                                       'CAD', @new_loc_id, 'Renoir Elliott');

-- =====================================================================
-- Verification queries (run after the inserts above):
--   SELECT * FROM location WHERE location_abbre = 'CAD';
--   SELECT division_abbre, division_name FROM division
--     WHERE location_abbre = 'CAD' ORDER BY division_abbre;
-- =====================================================================
