-- File untuk menambahkan aplikasi baru ke database yang sudah ada
-- Jalankan file ini jika database sudah ter-import sebelumnya

USE software_recommender;

-- Insert New Applications
INSERT INTO applications (name, description, platform, download_link) VALUES
('Evernote', 'Platform note-taking dengan fitur sinkronisasi cloud dan pencarian canggih', 'Both', 'https://evernote.com/download'),
('OneNote', 'Aplikasi note-taking Microsoft dengan fitur kolaborasi dan integrasi Office', 'Both', 'https://www.onenote.com/download'),
('Monday.com', 'Platform work management dengan visualisasi proyek yang powerful', 'Both', 'https://monday.com/download'),
('ClickUp', 'All-in-one project management dengan fitur task, docs, chat, dan time tracking', 'Both', 'https://clickup.com/download'),
('Obsidian', 'Aplikasi note-taking berbasis markdown dengan linking dan graph view', 'Both', 'https://obsidian.md/download'),
('Jira', 'Platform project management untuk tim development dengan agile tools', 'Both', 'https://www.atlassian.com/software/jira/download'),
('Basecamp', 'Platform project management sederhana dengan chat, to-do, dan file sharing', 'Both', 'https://basecamp.com/download'),
('Airtable', 'Database spreadsheet dengan fitur visual dan kolaborasi tim', 'Both', 'https://airtable.com/download'),
('TickTick', 'Task manager dengan calendar, habit tracker, dan pomodoro timer', 'Both', 'https://ticktick.com/download'),
('Things', 'Task manager elegan untuk Mac dan iOS dengan GTD methodology', 'Both', 'https://culturedcode.com/things/'),
('Any.do', 'Task manager sederhana dengan voice input dan calendar integration', 'Both', 'https://www.any.do/download'),
('Linear', 'Issue tracking modern untuk tim development dengan workflow yang cepat', 'Both', 'https://linear.app/download'),
('Roam Research', 'Note-taking dengan bi-directional linking dan graph database', 'Both', 'https://roamresearch.com/'),
('Microsoft Teams', 'Platform kolaborasi dengan chat, video call, dan file sharing', 'Both', 'https://www.microsoft.com/microsoft-teams/download-app'),
('Discord', 'Platform komunikasi dengan voice, video, dan screen sharing', 'Both', 'https://discord.com/download'),
('Miro', 'Whiteboard digital untuk brainstorming dan kolaborasi visual', 'Both', 'https://miro.com/download'),
('Figma', 'Tool design kolaboratif untuk UI/UX dengan real-time collaboration', 'Both', 'https://www.figma.com/downloads');

-- Get attribute IDs (assuming they already exist)
SET @collab_id = (SELECT id FROM attributes WHERE name = 'collaborative');
SET @single_id = (SELECT id FROM attributes WHERE name = 'single-user');
SET @visual_id = (SELECT id FROM attributes WHERE name = 'visual');
SET @kompleks_id = (SELECT id FROM attributes WHERE name = 'kompleks');
SET @note_id = (SELECT id FROM attributes WHERE name = 'note-taking');
SET @task_id = (SELECT id FROM attributes WHERE name = 'task-management');
SET @comm_id = (SELECT id FROM attributes WHERE name = 'communication');

-- Evernote (id = 8)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(8, @single_id, 0.90), -- single-user
(8, @note_id, 1.00), -- note-taking
(8, @kompleks_id, 0.80); -- kompleks

-- OneNote (id = 9)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(9, @collab_id, 0.80), -- collaborative
(9, @single_id, 0.80), -- single-user
(9, @note_id, 1.00), -- note-taking
(9, @kompleks_id, 0.70); -- kompleks

-- Monday.com (id = 10)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(10, @collab_id, 1.00), -- collaborative
(10, @visual_id, 1.00), -- visual
(10, @kompleks_id, 1.00), -- kompleks
(10, @task_id, 1.00); -- task-management

-- ClickUp (id = 11)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(11, @collab_id, 1.00), -- collaborative
(11, @kompleks_id, 1.00), -- kompleks
(11, @task_id, 1.00), -- task-management
(11, @note_id, 0.70); -- note-taking

-- Obsidian (id = 12)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(12, @single_id, 1.00), -- single-user
(12, @note_id, 1.00), -- note-taking
(12, @kompleks_id, 0.90), -- kompleks
(12, @visual_id, 0.70); -- visual

-- Jira (id = 13)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(13, @collab_id, 1.00), -- collaborative
(13, @kompleks_id, 1.00), -- kompleks
(13, @task_id, 1.00), -- task-management
(13, @visual_id, 0.60); -- visual

-- Basecamp (id = 14)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(14, @collab_id, 1.00), -- collaborative
(14, @comm_id, 1.00), -- communication
(14, @task_id, 0.80), -- task-management
(14, @kompleks_id, 0.60); -- kompleks

-- Airtable (id = 15)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(15, @collab_id, 1.00), -- collaborative
(15, @visual_id, 1.00), -- visual
(15, @kompleks_id, 1.00), -- kompleks
(15, @single_id, 0.70); -- single-user

-- TickTick (id = 16)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(16, @single_id, 0.90), -- single-user
(16, @task_id, 1.00), -- task-management
(16, @kompleks_id, 0.80); -- kompleks

-- Things (id = 17)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(17, @single_id, 1.00), -- single-user
(17, @task_id, 1.00), -- task-management
(17, @kompleks_id, 0.60); -- kompleks

-- Any.do (id = 18)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(18, @single_id, 0.90), -- single-user
(18, @task_id, 1.00), -- task-management
(18, @kompleks_id, 0.50); -- kompleks

-- Linear (id = 19)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(19, @collab_id, 1.00), -- collaborative
(19, @kompleks_id, 0.90), -- kompleks
(19, @task_id, 1.00), -- task-management
(19, @visual_id, 0.70); -- visual

-- Roam Research (id = 20)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(20, @single_id, 1.00), -- single-user
(20, @note_id, 1.00), -- note-taking
(20, @kompleks_id, 0.90), -- kompleks
(20, @visual_id, 0.80); -- visual

-- Microsoft Teams (id = 21)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(21, @collab_id, 1.00), -- collaborative
(21, @comm_id, 1.00), -- communication
(21, @kompleks_id, 0.90); -- kompleks

-- Discord (id = 22)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(22, @collab_id, 1.00), -- collaborative
(22, @comm_id, 1.00), -- communication
(22, @kompleks_id, 0.60); -- kompleks

-- Miro (id = 23)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(23, @collab_id, 1.00), -- collaborative
(23, @visual_id, 1.00), -- visual
(23, @kompleks_id, 0.80); -- kompleks

-- Figma (id = 24)
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(24, @collab_id, 1.00), -- collaborative
(24, @visual_id, 1.00), -- visual
(24, @kompleks_id, 1.00); -- kompleks

