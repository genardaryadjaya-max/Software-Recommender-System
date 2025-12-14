-- Database Schema for Software Recommender System
-- Create Database
CREATE DATABASE IF NOT EXISTS software_recommender;
USE software_recommender;

-- Table: applications
CREATE TABLE IF NOT EXISTS applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    platform ENUM('PC', 'Mobile', 'Both') DEFAULT 'Both',
    download_link VARCHAR(255),
    icon_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: attributes
CREATE TABLE IF NOT EXISTS attributes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: application_attributes (Many-to-Many relationship)
CREATE TABLE IF NOT EXISTS application_attributes (
    application_id INT NOT NULL,
    attribute_id INT NOT NULL,
    weight DECIMAL(3,2) DEFAULT 1.00,
    PRIMARY KEY (application_id, attribute_id),
    FOREIGN KEY (application_id) REFERENCES applications(id) ON DELETE CASCADE,
    FOREIGN KEY (attribute_id) REFERENCES attributes(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert Attributes
INSERT INTO attributes (name, description) VALUES
('collaborative', 'Mendukung kerja tim dan kolaborasi'),
('single-user', 'Dirancang untuk penggunaan individu'),
('visual', 'Menggunakan elemen visual seperti board, diagram, dan grafik'),
('kompleks', 'Memiliki fitur lengkap dan canggih'),
('note-taking', 'Fokus pada pencatatan dan dokumentasi'),
('task-management', 'Fokus pada manajemen tugas dan to-do list'),
('communication', 'Memiliki fitur komunikasi dan chat');

-- Insert Applications
INSERT INTO applications (name, description, platform, download_link) VALUES
('Trello', 'Papan visual untuk mengelola proyek dan tugas dengan sistem kanban', 'Both', 'https://trello.com/download'),
('Notion', 'All-in-one workspace untuk notes, docs, dan project management', 'Both', 'https://www.notion.so/product'),
('Asana', 'Platform manajemen proyek untuk tim dengan fitur kolaborasi lengkap', 'Both', 'https://asana.com/download'),
('Microsoft To Do', 'Aplikasi sederhana untuk mengelola daftar tugas harian', 'Both', 'https://todo.microsoft.com/'),
('Google Calendar', 'Kalender digital untuk mengatur jadwal dan acara', 'Both', 'https://calendar.google.com/calendar/about/'),
('Slack', 'Platform komunikasi tim dengan channels, direct messages, dan integrasi', 'Both', 'https://slack.com/downloads'),
('Todoist', 'Task manager yang powerful dengan fitur produktivitas canggih', 'Both', 'https://todoist.com/download'),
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
('Figma', 'Tool design kolaboratif untuk UI/UX dengan real-time collaboration', 'Both', 'https://www.figma.com/downloads'),
('Adobe Photoshop', 'Software editing foto dan desain grafis profesional dengan tools lengkap', 'PC', 'https://www.adobe.com/products/photoshop.html'),
('Adobe Illustrator', 'Software desain vector dan ilustrasi profesional untuk logo dan artwork', 'PC', 'https://www.adobe.com/products/illustrator.html'),
('Adobe Premiere Pro', 'Software editing video profesional dengan fitur advanced', 'PC', 'https://www.adobe.com/products/premiere.html'),
('Adobe After Effects', 'Software motion graphics dan visual effects untuk video', 'PC', 'https://www.adobe.com/products/aftereffects.html'),
('Adobe XD', 'Tool design UI/UX dengan prototyping dan collaboration', 'Both', 'https://www.adobe.com/products/xd.html'),
('Adobe InDesign', 'Software layout dan publishing untuk majalah, buku, dan dokumen', 'PC', 'https://www.adobe.com/products/indesign.html'),
('CorelDRAW', 'Software desain vector dan ilustrasi dengan tools powerful', 'PC', 'https://www.coreldraw.com/'),
('Canva', 'Platform desain grafis online dengan template siap pakai', 'Both', 'https://www.canva.com/'),
('Sketch', 'Tool design UI/UX untuk Mac dengan fitur prototyping', 'PC', 'https://www.sketch.com/'),
('InVision', 'Platform design collaboration dengan prototyping dan feedback', 'Both', 'https://www.invisionapp.com/'),
('GIMP', 'Software editing gambar open-source dan gratis', 'PC', 'https://www.gimp.org/downloads/'),
('Blender', 'Software 3D modeling, animation, dan rendering gratis', 'PC', 'https://www.blender.org/download/'),
('Zoom', 'Platform video conferencing dengan fitur meeting dan webinar', 'Both', 'https://zoom.us/download'),
('Google Meet', 'Platform video call dari Google dengan integrasi Gmail', 'Both', 'https://meet.google.com/'),
('Microsoft Excel', 'Spreadsheet dengan formula, chart, dan data analysis', 'Both', 'https://www.microsoft.com/microsoft-365/excel'),
('Microsoft Word', 'Word processor untuk dokumen, laporan, dan tulisan', 'Both', 'https://www.microsoft.com/microsoft-365/word'),
('Microsoft PowerPoint', 'Software presentasi dengan animasi dan template', 'Both', 'https://www.microsoft.com/microsoft-365/powerpoint'),
('Google Docs', 'Word processor online dengan real-time collaboration', 'Both', 'https://www.google.com/docs/about/'),
('Google Sheets', 'Spreadsheet online dengan formula dan collaboration', 'Both', 'https://www.google.com/sheets/about/'),
('Google Slides', 'Tool presentasi online dengan template dan sharing', 'Both', 'https://www.google.com/slides/about/'),
('VS Code', 'Code editor ringan dengan extensions dan Git integration', 'PC', 'https://code.visualstudio.com/download'),
('Sublime Text', 'Code editor cepat dengan multiple cursors dan plugins', 'PC', 'https://www.sublimetext.com/download'),
('Notion AI', 'Workspace dengan AI assistant untuk notes dan docs', 'Both', 'https://www.notion.so/product/ai'),
('Grammarly', 'Tool pengecekan grammar dan writing assistant', 'Both', 'https://www.grammarly.com/'),
('Dropbox', 'Cloud storage dengan file sharing dan sync', 'Both', 'https://www.dropbox.com/download'),
('Google Drive', 'Cloud storage dengan 15GB gratis dan collaboration', 'Both', 'https://www.google.com/drive/download/'),
('OneDrive', 'Cloud storage Microsoft dengan integrasi Office', 'Both', 'https://www.microsoft.com/microsoft-365/onedrive/download'),
('Spotify', 'Platform streaming musik dengan playlist dan podcast', 'Both', 'https://www.spotify.com/download/'),
('YouTube Music', 'Streaming musik dari YouTube dengan rekomendasi', 'Both', 'https://music.youtube.com/'),
('Pomodoro Timer', 'Aplikasi teknik Pomodoro untuk meningkatkan fokus', 'Both', 'https://pomofocus.io/'),
('Forest', 'Aplikasi fokus dengan gamification dan tree planting', 'Both', 'https://www.forestapp.cc/'),
('RescueTime', 'Time tracking otomatis untuk analisis produktivitas', 'Both', 'https://www.rescuetime.com/download');

-- Insert Application-Attribute Relationships
-- Trello
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(1, 1, 1.00), -- collaborative
(1, 3, 1.00), -- visual
(1, 6, 1.00); -- task-management

-- Notion
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(2, 1, 0.80), -- collaborative
(2, 2, 0.80), -- single-user
(2, 4, 1.00), -- kompleks
(2, 5, 1.00), -- note-taking
(2, 6, 0.70); -- task-management

-- Asana
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(3, 1, 1.00), -- collaborative
(3, 4, 1.00), -- kompleks
(3, 6, 1.00); -- task-management

-- Microsoft To Do
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(4, 2, 1.00), -- single-user
(4, 6, 1.00); -- task-management

-- Google Calendar
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(5, 1, 0.70), -- collaborative
(5, 2, 0.70); -- single-user

-- Slack
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(6, 1, 1.00), -- collaborative
(6, 7, 1.00); -- communication

-- Todoist
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(7, 2, 0.80), -- single-user
(7, 4, 0.70), -- kompleks
(7, 6, 1.00); -- task-management

-- Evernote
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(8, 2, 0.90), -- single-user
(8, 5, 1.00), -- note-taking
(8, 4, 0.80); -- kompleks

-- OneNote
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(9, 1, 0.80), -- collaborative
(9, 2, 0.80), -- single-user
(9, 5, 1.00), -- note-taking
(9, 4, 0.70); -- kompleks

-- Monday.com
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(10, 1, 1.00), -- collaborative
(10, 3, 1.00), -- visual
(10, 4, 1.00), -- kompleks
(10, 6, 1.00); -- task-management

-- ClickUp
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(11, 1, 1.00), -- collaborative
(11, 4, 1.00), -- kompleks
(11, 6, 1.00), -- task-management
(11, 5, 0.70); -- note-taking

-- Obsidian
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(12, 2, 1.00), -- single-user
(12, 5, 1.00), -- note-taking
(12, 4, 0.90), -- kompleks
(12, 3, 0.70); -- visual

-- Jira
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(13, 1, 1.00), -- collaborative
(13, 4, 1.00), -- kompleks
(13, 6, 1.00), -- task-management
(13, 3, 0.60); -- visual

-- Basecamp
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(14, 1, 1.00), -- collaborative
(14, 7, 1.00), -- communication
(14, 6, 0.80), -- task-management
(14, 4, 0.60); -- kompleks

-- Airtable
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(15, 1, 1.00), -- collaborative
(15, 3, 1.00), -- visual
(15, 4, 1.00), -- kompleks
(15, 2, 0.70); -- single-user

-- TickTick
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(16, 2, 0.90), -- single-user
(16, 6, 1.00), -- task-management
(16, 4, 0.80); -- kompleks

-- Things
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(17, 2, 1.00), -- single-user
(17, 6, 1.00), -- task-management
(17, 4, 0.60); -- kompleks

-- Any.do
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(18, 2, 0.90), -- single-user
(18, 6, 1.00), -- task-management
(18, 4, 0.50); -- kompleks

-- Linear
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(19, 1, 1.00), -- collaborative
(19, 4, 0.90), -- kompleks
(19, 6, 1.00), -- task-management
(19, 3, 0.70); -- visual

-- Roam Research
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(20, 2, 1.00), -- single-user
(20, 5, 1.00), -- note-taking
(20, 4, 0.90), -- kompleks
(20, 3, 0.80); -- visual

-- Microsoft Teams
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(21, 1, 1.00), -- collaborative
(21, 7, 1.00), -- communication
(21, 4, 0.90); -- kompleks

-- Discord
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(22, 1, 1.00), -- collaborative
(22, 7, 1.00), -- communication
(22, 4, 0.60); -- kompleks

-- Miro
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(23, 1, 1.00), -- collaborative
(23, 3, 1.00), -- visual
(23, 4, 0.80); -- kompleks

-- Figma
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(24, 1, 1.00), -- collaborative
(24, 3, 1.00), -- visual
(24, 4, 1.00); -- kompleks

-- Adobe Photoshop
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(25, 2, 0.90), -- single-user
(25, 3, 1.00), -- visual
(25, 4, 1.00); -- kompleks

-- Adobe Illustrator
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(26, 2, 0.90), -- single-user
(26, 3, 1.00), -- visual
(26, 4, 1.00); -- kompleks

-- Adobe Premiere Pro
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(27, 2, 0.90), -- single-user
(27, 3, 1.00), -- visual
(27, 4, 1.00); -- kompleks

-- Adobe After Effects
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(28, 2, 0.90), -- single-user
(28, 3, 1.00), -- visual
(28, 4, 1.00); -- kompleks

-- Adobe XD
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(29, 1, 0.90), -- collaborative
(29, 3, 1.00), -- visual
(29, 4, 0.90); -- kompleks

-- Adobe InDesign
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(30, 2, 0.90), -- single-user
(30, 3, 1.00), -- visual
(30, 4, 1.00); -- kompleks

-- CorelDRAW
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(31, 2, 0.90), -- single-user
(31, 3, 1.00), -- visual
(31, 4, 1.00); -- kompleks

-- Canva
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(32, 1, 0.80), -- collaborative
(32, 2, 0.80), -- single-user
(32, 3, 1.00), -- visual
(32, 4, 0.70); -- kompleks

-- Sketch
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(33, 1, 0.80), -- collaborative
(33, 3, 1.00), -- visual
(33, 4, 0.90); -- kompleks

-- InVision
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(34, 1, 1.00), -- collaborative
(34, 3, 1.00), -- visual
(34, 4, 0.80); -- kompleks

-- GIMP
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(35, 2, 1.00), -- single-user
(35, 3, 1.00), -- visual
(35, 4, 0.90); -- kompleks

-- Blender
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(36, 2, 0.90), -- single-user
(36, 3, 1.00), -- visual
(36, 4, 1.00); -- kompleks

-- Zoom
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(37, 1, 1.00), -- collaborative
(37, 7, 1.00), -- communication
(37, 4, 0.80); -- kompleks

-- Google Meet
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(38, 1, 1.00), -- collaborative
(38, 7, 1.00), -- communication
(38, 4, 0.70); -- kompleks

-- Microsoft Excel
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(39, 1, 0.90), -- collaborative
(39, 2, 0.90), -- single-user
(39, 4, 1.00); -- kompleks

-- Microsoft Word
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(40, 1, 0.90), -- collaborative
(40, 2, 0.90), -- single-user
(40, 4, 0.80); -- kompleks

-- Microsoft PowerPoint
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(41, 1, 0.90), -- collaborative
(41, 2, 0.90), -- single-user
(41, 3, 0.80), -- visual
(41, 4, 0.80); -- kompleks

-- Google Docs
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(42, 1, 1.00), -- collaborative
(42, 2, 0.80), -- single-user
(42, 4, 0.70); -- kompleks

-- Google Sheets
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(43, 1, 1.00), -- collaborative
(43, 2, 0.80), -- single-user
(43, 4, 0.80); -- kompleks

-- Google Slides
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(44, 1, 1.00), -- collaborative
(44, 2, 0.80), -- single-user
(44, 3, 0.80), -- visual
(44, 4, 0.70); -- kompleks

-- VS Code
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(45, 2, 0.90), -- single-user
(45, 4, 0.90); -- kompleks

-- Sublime Text
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(46, 2, 1.00), -- single-user
(46, 4, 0.70); -- kompleks

-- Notion AI
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(47, 1, 0.80), -- collaborative
(47, 2, 0.80), -- single-user
(47, 4, 1.00), -- kompleks
(47, 5, 1.00); -- note-taking

-- Grammarly
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(48, 2, 1.00), -- single-user
(48, 4, 0.60); -- kompleks

-- Dropbox
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(49, 1, 0.90), -- collaborative
(49, 2, 0.90), -- single-user
(49, 4, 0.60); -- kompleks

-- Google Drive
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(50, 1, 1.00), -- collaborative
(50, 2, 0.90), -- single-user
(50, 4, 0.70); -- kompleks

-- OneDrive
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(51, 1, 0.90), -- collaborative
(51, 2, 0.90), -- single-user
(51, 4, 0.70); -- kompleks

-- Spotify
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(52, 2, 0.90), -- single-user
(52, 4, 0.60); -- kompleks

-- YouTube Music
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(53, 2, 0.90), -- single-user
(53, 4, 0.60); -- kompleks

-- Pomodoro Timer
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(54, 2, 1.00), -- single-user
(54, 4, 0.40); -- kompleks

-- Forest
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(55, 2, 1.00), -- single-user
(55, 3, 0.60), -- visual
(55, 4, 0.50); -- kompleks

-- RescueTime
INSERT INTO application_attributes (application_id, attribute_id, weight) VALUES
(56, 2, 1.00), -- single-user
(56, 4, 0.70); -- kompleks

