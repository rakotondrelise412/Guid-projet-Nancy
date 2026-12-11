INSERT INTO role(name) VALUES 
    ('Admin'),
    ('Pépiniériste'),
    ('Patrouilleur'),
    ('Reboiseur'),
    ('Comptable')
;

INSERT INTO gender(name) VALUES 
    ('Masculin'),
    ('Féminin')
;

INSERT INTO person(last_name, first_name, id_gender, email, phone_number, address, created_at, updated_at, is_deleted, id_role) VALUES
    ('RABEZAKARISON', 'Nancy', 2, 'nancy@gmail.com', '0325291644', 'IPT 127 Antanety Bemasoandro', NOW(), NOW(), false, 2),
    ('RAMANAMIHAJA', 'Voahary', 1, 'voahary@gmail.com', '0383403810', 'IPT 127 Antanety Bemasoandro', NOW(), NOW(), false, 4),
    ('RANDRIA', 'Jean', 1, 'jean@gmail.com', '0341276080', 'ABC 10 Belo-sur-mer', NOW(), NOW(), false, 3),
    ('RAKOTO', 'Paul', 1, 'paul@gmail.com', '0341276081', 'DEF 11 Belo-sur-mer', NOW(), NOW(), false, 1),
    ('RANAIVO', 'Bernard', 1, 'bernard@gmail.com', '0341276082', 'GHI 12 Belo-sur-mer', NOW(), NOW(), false, 5),
    ('RABENJA', 'Tsinjo', 1, 'tsinjo@gmail.com', '0386671245', 'JKL 13 Belo-sur-mer', NOW(), NOW(), false, 2),
    ('RAMAVO', 'Rojo', 1, 'rojo@gmail.com', '0384753026', 'MNO 14 Belo-sur-mer', NOW(), NOW(), false, 2)
;

INSERT INTO species_type(name, created_at, updated_at, is_deleted) VALUES
    ('Autochtone', NOW(), NOW(), false),
    ('Non-Autochtone', NOW(), NOW(), false)
;

INSERT INTO species (mg_name, fr_name, en_name, density, scientific_name, created_at, updated_at, is_deleted, id_species_type) VALUES
    ('Baobab', 'Baobab de Madagascar', 'Madagascar Baobab', 0.8, 'Adansonia za', NOW(), NOW(), false, 1),
    ('Katrafay', 'Katrafay', 'Katrafay', 1.2, 'Cedrelopsis grevei', NOW(), NOW(), false, 1),
    ('Hazomalany', 'Bois de rose', 'Rosewood', 1.0, 'Dalbergia baronii', NOW(), NOW(), false, 1),
    ('Acacia', 'Acacia', 'Acacia', 1.1, 'Acacia mangium', NOW(), NOW(), false, 2),
    ('Eucalyptus', 'Eucalyptus', 'Eucalyptus', 1.3, 'Eucalyptus robusta', NOW(), NOW(), false, 2)
;

INSERT INTO site(name, location) VALUES
    ('Ankarafantsika', ST_GeomFromText('POINT(46.8167 -16.3167)', 4326)),
    ('Kirindy', ST_GeomFromText('POINT(44.65 -20.07)', 4326)),
    ('Mikea', ST_GeomFromText('POINT(43.75 -22.83)', 4326)),
    ('Bemaraha', ST_GeomFromText('POINT(44.75 -19.15)', 4326)),
    ('Andohahela', ST_GeomFromText('POINT(46.75 -24.75)', 4326))
;

INSERT INTO species_site (is_actu, created_at, updated_at, is_deleted, Id_site, Id_species) VALUES
    (true, NOW(), NOW(), false, 1, 1),
    (true, NOW(), NOW(), false, 1, 2),
    (true, NOW(), NOW(), false, 1, 3),
    (true, NOW(), NOW(), false, 2, 2),
    (true, NOW(), NOW(), false, 2, 4),
    (true, NOW(), NOW(), false, 3, 5),
    (true, NOW(), NOW(), false, 4, 1),
    (true, NOW(), NOW(), false, 5, 3)
;

INSERT INTO species_stock (date_stock, quantity, is_in, created_at, updated_at, is_deleted, is_synced, Id_site, Id_species) VALUES
    ('2026-01-10', 500, true, NOW(), NOW(), false, true, 1, 1),
    ('2026-01-15', 200, false, NOW(), NOW(), false, true, 1, 1),
    ('2026-02-01', 300, true, NOW(), NOW(), false, true, 1, 2),
    ('2026-02-05', 100, false, NOW(), NOW(), false, true, 2, 2),
    ('2026-02-12', 400, true, NOW(), NOW(), false, true, 3, 5)
;

INSERT INTO task (created_at, updated_at, is_deleted, input_type, name) VALUES
    (NOW(), NOW(), false, 'number', 'Arrosage'),
    (NOW(), NOW(), false, 'number', 'Désherbage'),
    (NOW(), NOW(), false, 'number', 'Préparation sol'),
    (NOW(), NOW(), false, 'number', 'Semis')
;

INSERT INTO work_day (date_work_day, created_at, updated_at, is_deleted, is_synced, Id_site) VALUES
    ('2026-02-01', NOW(), NOW(), false, true, 1),
    ('2026-02-02', NOW(), NOW(), false, true, 1),
    ('2026-02-03', NOW(), NOW(), false, true, 2),
    ('2026-02-04', NOW(), NOW(), false, true, 3)
;

INSERT INTO pointing (time_pointing, is_entry, created_at, updated_at, is_deleted, is_synced, id_person, id_work_day) VALUES
    ('08:00', true, NOW(), NOW(), false, true, 1, 1),
    ('17:00', false, NOW(), NOW(), false, true, 1, 1),
    ('08:15', true, NOW(), NOW(), false, true, 2, 2),
    ('16:45', false, NOW(), NOW(), false, true, 2, 2),
    ('08:10', true, NOW(), NOW(), false, true, 3, 3)
;

INSERT INTO task_execution (quantity, Id_task, id_work_day, description, created_at, updated_at, is_deleted, is_synced) VALUES
    (50, 1, 1, 'Arrosage matin', NOW(), NOW(), false, true),
    (30, 2, 1, 'Nettoyage zone A', NOW(), NOW(), false, true),
    (100, 4, 2, 'Semis Baobab', NOW(), NOW(), false, true),
    (40, 1, 3, 'Arrosage site 2', NOW(), NOW(), false, true)
;

INSERT INTO pot (created_at, updated_at, is_deleted, size) VALUES
    (NOW(), NOW(), false, 5.00),
    (NOW(), NOW(), false, 7.50),
    (NOW(), NOW(), false, 10.00),
    (NOW(), NOW(), false, 15.00)
;

INSERT INTO plot (name, width, length, created_at, updated_at, is_deleted, is_synced, Id_site) VALUES
    ('Plot A', 10, 20, NOW(), NOW(), false, true, 1),
    ('Plot B', 15, 25, NOW(), NOW(), false, true, 1),
    ('Plot C', 12, 18, NOW(), NOW(), false, true, 2)
;

INSERT INTO plot_capacity
(quantity, is_active, created_at, updated_at, is_deleted, is_synced, Id_pot, Id_plot)
VALUES
    -- Plot A (site 1)
    (500, true, NOW(), NOW(), false, true, 1, 1),
    (300, false, NOW(), NOW(), false, true, 2, 1),

    -- Plot B (site 1)
    (400, true, NOW(), NOW(), false, true, 2, 2),
    (200, false, NOW(), NOW(), false, true, 3, 2),

    -- Plot C (site 2)
    (600, true, NOW(), NOW(), false, true, 3, 3),
    (350, false, NOW(), NOW(), false, true, 4, 3)
;

INSERT INTO plotting (date_plotting, quantity, ranking, is_active, created_at, updated_at, is_deleted, is_synced, Id_plot, Id_species) VALUES
    ('2026-02-01', 300, 1, true, NOW(), NOW(), false, true, 1, 1),
    ('2026-02-02', 200, 2, true, NOW(), NOW(), false, true, 2, 2),
    ('2026-02-03', 400, 1, true, NOW(), NOW(), false, true, 3, 4)
;

INSERT INTO germination (date_germination, quantity, is_end, created_at, updated_at, is_deleted, is_synced, Id_plotting) VALUES
    ('2026-02-05', 250, false, NOW(), NOW(), false, true, 1),
    ('2026-02-07', 180, false, NOW(), NOW(), false, true, 2),
    ('2026-02-10', 350, true, NOW(), NOW(), false, true, 3)
;

INSERT INTO plant_death (date_plant_death, quantity, created_at, updated_at, is_deleted, is_synced, Id_plotting) VALUES
    ('2026-02-08', 20, NOW(), NOW(), false, true, 1),
    ('2026-02-09', 15, NOW(), NOW(), false, true, 2),
    ('2026-02-12', 30, NOW(), NOW(), false, true, 3)
;

INSERT INTO severity (name, created_at, updated_at, is_deleted) VALUES
    ('Faible', NOW(), NOW(), false),
    ('Moyenne', NOW(), NOW(), false),
    ('Élevée', NOW(), NOW(), false),
    ('Critique', NOW(), NOW(), false)
;

INSERT INTO nursery_type_incident (created_at, updated_at, is_deleted, name) VALUES
    (NOW(), NOW(), false, 'Maladie des plants'),
    (NOW(), NOW(), false, 'Manque d’eau'),
    (NOW(), NOW(), false, 'Attaque d’insectes'),
    (NOW(), NOW(), false, 'Vol de matériel'),
    (NOW(), NOW(), false, 'Dégât climatique')
;

INSERT INTO nursery_observation_type (created_at, updated_at, is_deleted, name) VALUES
    (NOW(), NOW(), false, 'Observation croissance'),
    (NOW(), NOW(), false, 'Contrôle humidité'),
    (NOW(), NOW(), false, 'Contrôle qualité'),
    (NOW(), NOW(), false, 'Observation feuilles'),
    (NOW(), NOW(), false, 'Inspection générale')
;

INSERT INTO nursery_incident 
(datetime_incident, description, image, created_at, updated_at, is_deleted, is_synced, Id_site, Id_user, Id_severity, Id_nursery_type_incident)
VALUES
    ('2026-01-05 09:15:00', 'Insectes détectés sur Baobab', 'incident1.jpg', NOW(), NOW(), false, true, 1, 1, 2, 3),
    ('2026-01-20 14:30:00', 'Système d’arrosage en panne', 'incident2.jpg', NOW(), NOW(), false, true, 1, 1, 3, 2),
    ('2026-02-02 10:45:00', 'Plants malades dans zone B', 'incident3.jpg', NOW(), NOW(), false, true, 2, 1, 3, 1),
    ('2026-02-10 16:00:00', 'Tempête a endommagé les semis', 'incident4.jpg', NOW(), NOW(), false, true, 3, 1, 4, 5),
    ('2026-02-18 08:20:00', 'Suspicion de vol de pots', 'incident5.jpg', NOW(), NOW(), false, true, 4, 1, 4, 4),
    ('2026-03-03 11:10:00', 'Manque d’eau prolongé', 'incident6.jpg', NOW(), NOW(), false, true, 5, 1, 3, 2),
    ('2026-03-15 13:25:00', 'Propagation rapide maladie', 'incident7.jpg', NOW(), NOW(), false, true, 2, 1, 4, 1)
;

INSERT INTO nursery_observation
(datetime_observation, description, image, created_at, updated_at, is_deleted, is_synced, id_nursery_type_observation, Id_user, Id_site)
VALUES
    ('2026-01-06 08:30:00', 'Bonne croissance des Baobab', 'obs1.jpg', NOW(), NOW(), false, true, 1, 1, 1),
    ('2026-01-25 09:45:00', 'Humidité correcte', 'obs2.jpg', NOW(), NOW(), false, true, 2, 1, 1),
    ('2026-02-03 10:00:00', 'Feuilles jaunissantes observées', 'obs3.jpg', NOW(), NOW(), false, true, 4, 1, 2),
    ('2026-02-12 15:20:00', 'Inspection générale satisfaisante', 'obs4.jpg', NOW(), NOW(), false, true, 5, 1, 3),
    ('2026-02-20 11:40:00', 'Contrôle qualité OK', 'obs5.jpg', NOW(), NOW(), false, true, 3, 1, 4),
    ('2026-03-05 09:00:00', 'Croissance rapide des semis', 'obs6.jpg', NOW(), NOW(), false, true, 1, 1, 5),
    ('2026-03-18 14:10:00', 'Humidité légèrement basse', 'obs7.jpg', NOW(), NOW(), false, true, 2, 1, 2)
;
