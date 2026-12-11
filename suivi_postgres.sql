CREATE EXTENSION IF NOT EXISTS postgis;

-- Authentification
CREATE TABLE role(
   Id_role SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_role)
);

CREATE TABLE gender(
   Id_gender SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_gender)
);

-- *****
CREATE TABLE person(
   Id_person SERIAL,
   last_name VARCHAR(50)  NOT NULL,
   first_name VARCHAR(50)  NOT NULL,
   Id_gender INTEGER  NOT NULL,
   email VARCHAR(100) ,
   phone_number VARCHAR(25),
   address VARCHAR(100)  NOT NULL,
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   Id_role INTEGER NOT NULL,
   Id_site INTEGER DEFAULT NULL,
   PRIMARY KEY(Id_person),
   FOREIGN KEY(Id_gender) REFERENCES gender(Id_gender),
   FOREIGN KEY(Id_role) REFERENCES role(Id_role),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site)
);

-- *****
CREATE TABLE users(
   Id_user SERIAL,
   username VARCHAR(50) NOT NULL,
   password VARCHAR(250)  NOT NULL,
   Id_person INTEGER NOT NULL,
   PRIMARY KEY(Id_user),
   UNIQUE(username),
   UNIQUE(Id_person),
   FOREIGN KEY(Id_person) REFERENCES person(Id_person)
);


-- Espèces
CREATE TABLE species_type(
   Id_species_type SERIAL,
   name VARCHAR(50)  NOT NULL,
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   PRIMARY KEY(Id_species_type)
);

CREATE TABLE species(
   Id_species SERIAL,
   mg_name VARCHAR(50),
   fr_name VARCHAR(50),
   en_name VARCHAR(50),
   density NUMERIC(15,2) NOT NULL,
   scientific_name VARCHAR(50) ,
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   Id_species_type INTEGER NOT NULL,
   PRIMARY KEY(Id_species),
   FOREIGN KEY(Id_species_type) REFERENCES species_type(Id_species_type)
);


-- Niveau de gravité
CREATE TABLE severity(
   Id_severity SERIAL,
   name VARCHAR(50)  NOT NULL,
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   PRIMARY KEY(Id_severity)
);


-- Pépinière
CREATE TABLE site(
   Id_site SERIAL,
   name VARCHAR(50)  NOT NULL,
   location GEOMETRY(point, 4326),
   PRIMARY KEY(Id_site)
);

-- CREATE TABLE site_member(
--    Id_site INTEGER,
--    Id_person INTEGER,
--    PRIMARY KEY(Id_site, Id_person),
--    FOREIGN KEY(Id_site) REFERENCES site(Id_site),
--    FOREIGN KEY(Id_person) REFERENCES person(Id_person)
-- );

CREATE TABLE work_day(
   id_work_day SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_work_day DATE NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_site INTEGER NOT NULL,
   PRIMARY KEY(id_work_day),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site)
);

CREATE TABLE pointing(
   Id_pointing SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   time_pointing TIME NOT NULL,
   is_entry BOOLEAN NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   id_person INTEGER NOT NULL,
   id_work_day INTEGER NOT NULL,
   PRIMARY KEY(Id_pointing),
   FOREIGN KEY(id_person) REFERENCES person(id_person),
   FOREIGN KEY(id_work_day) REFERENCES work_day(id_work_day)
);

CREATE TABLE task(
   Id_task SERIAL,
   name VARCHAR(50)  NOT NULL,
   input_type VARCHAR(100),
   PRIMARY KEY(Id_task)
);

CREATE TABLE task_execution(
   Id_task_execution SERIAL,
   quantity INTEGER DEFAULT 0,
   uuid UUID DEFAULT gen_random_uuid(),
   Id_task INTEGER,
   id_work_day INTEGER,
   description VARCHAR(255),
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN,
   PRIMARY KEY(Id_task_execution),
   FOREIGN KEY(Id_task) REFERENCES task(Id_task),
   FOREIGN KEY(Id_work_day) REFERENCES work_day(Id_work_day)
);

-- *****
CREATE TABLE species_site(
   id_species_site SERIAL,
   is_actu BOOLEAN,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   Id_site INTEGER,
   Id_species INTEGER,
   PRIMARY KEY(id_species_site),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species)
);

CREATE TABLE species_stock(
   Id_species_stock SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_stock DATE NOT NULL,
   quantity INTEGER NOT NULL,
   is_in BOOLEAN NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_site INTEGER NOT NULL,
   Id_species INTEGER NOT NULL,
   PRIMARY KEY(Id_species_stock),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species)
);

CREATE TABLE pot(
   Id_pot SERIAL,
   size NUMERIC(15,2)   NOT NULL,
   PRIMARY KEY(Id_pot)
);

CREATE TABLE plot(
   Id_plot SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   name VARCHAR(50)  NOT NULL,
   width NUMERIC(15,2)   NOT NULL,
   length NUMERIC(15,2)   NOT NULL,
   created_at TIMESTAMP,                                             
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_site INTEGER NOT NULL,
   PRIMARY KEY(Id_plot),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site)
);

CREATE TABLE plot_capacity(
   Id_plot_capacity SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   quantity INTEGER NOT NULL,
   is_active BOOLEAN DEFAULT TRUE,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN,
   Id_pot INTEGER NOT NULL,
   Id_plot INTEGER NOT NULL,
   PRIMARY KEY(Id_plot_capacity),
   FOREIGN KEY(Id_pot) REFERENCES pot(Id_pot),
   FOREIGN KEY(Id_plot) REFERENCES plot(Id_plot)
);

CREATE TABLE plotting(
   Id_plotting SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_plotting DATE NOT NULL,
   quantity INTEGER NOT NULL,
   ranking INTEGER,
   is_active BOOLEAN DEFAULT TRUE,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_plot INTEGER NOT NULL,
   Id_species INTEGER NOT NULL,
   PRIMARY KEY(Id_plotting),
   FOREIGN KEY(Id_plot) REFERENCES plot(Id_plot),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species)
);

CREATE TABLE germination(
   Id_germination SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_germination DATE NOT NULL,
   quantity INTEGER NOT NULL,
   is_end BOOLEAN DEFAULT FALSE,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN,
   Id_plotting INTEGER NOT NULL,
   PRIMARY KEY(Id_germination),
   FOREIGN KEY(Id_plotting) REFERENCES plotting(Id_plotting)
);

CREATE TABLE germination_time(
   Id_germination_time SERIAL,
   day_first INTEGER NOT NULL,
   day_last INTEGER NOT NULL,
   Id_plotting INTEGER NOT NULL,
   PRIMARY KEY(Id_germination_time),
   FOREIGN KEY(Id_plotting) REFERENCES plotting(Id_plotting)
);

CREATE TABLE plant_death(
   id_plant_death SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_plant_death DATE NOT NULL,
   quantity INTEGER NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_plotting INTEGER NOT NULL,
   PRIMARY KEY(id_plant_death),
   FOREIGN KEY(Id_plotting) REFERENCES plotting(Id_plotting)
);

CREATE TABLE nursery_type_incident(
   Id_nursery_type_incident SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_nursery_type_incident)
);

CREATE TABLE nursery_incident(
   Id_nursery_incident SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   datetime_incident TIMESTAMP NOT NULL,
   description VARCHAR(255) ,
   image VARCHAR(100) ,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_site INTEGER NOT NULL,
   Id_user INTEGER NOT NULL,
   Id_severity INTEGER NOT NULL,
   Id_nursery_type_incident INTEGER NOT NULL,
   PRIMARY KEY(Id_nursery_incident),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site),
   FOREIGN KEY(Id_user) REFERENCES users(Id_user),
   FOREIGN KEY(Id_severity) REFERENCES severity(Id_severity),
   FOREIGN KEY(Id_nursery_type_incident) REFERENCES nursery_type_incident(Id_nursery_type_incident)
);

CREATE TABLE nursery_observation_type(
   Id_nursery_observation_type SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_nursery_observation_type)
);

CREATE TABLE nursery_observation(
   Id_nursery_observation SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   datetime_observation TIMESTAMP NOT NULL,
   description VARCHAR(255)  NOT NULL,
   image VARCHAR(100) ,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_deleted BOOLEAN DEFAULT FALSE,
   is_synced BOOLEAN NOT NULL,
   Id_nursery_observation_type INTEGER NOT NULL,
   Id_user INTEGER NOT NULL,
   Id_site INTEGER NOT NULL,
   PRIMARY KEY(Id_nursery_observation),
   FOREIGN KEY(Id_nursery_observation_type) REFERENCES nursery_observation_type(Id_nursery_observation_type),
   FOREIGN KEY(Id_user) REFERENCES users(Id_user),
   FOREIGN KEY(Id_site) REFERENCES site(Id_site)
);

-- Reforestation
CREATE TABLE type_zone(
   Id_type_zone SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_type_zone)
);

CREATE TABLE zone(
   Id_zone SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   name VARCHAR(50)  NOT NULL,
   area NUMERIC(15,2)   NOT NULL,
   geom GEOMETRY(Polygon, 4326),
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_type_zone INTEGER NOT NULL,
   PRIMARY KEY(Id_zone),
   FOREIGN KEY(Id_type_zone) REFERENCES type_zone(Id_type_zone)
);

CREATE TABLE zone_need(
   Id_species INTEGER,
   uuid UUID DEFAULT gen_random_uuid(),
   Id_zone INTEGER,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN,
   PRIMARY KEY(Id_species, Id_zone),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species),
   FOREIGN KEY(Id_zone) REFERENCES zone(Id_zone)
);

CREATE TABLE reforestation(
   Id_reforestation SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_reforestation DATE NOT NULL,
   quantity INTEGER NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_zone INTEGER NOT NULL,
   PRIMARY KEY(Id_reforestation),
   FOREIGN KEY(Id_zone) REFERENCES zone(Id_zone)
);

CREATE TABLE reforestation_detail(
   Id_reforestation_detail SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_species INTEGER NOT NULL,
   Id_reforestation INTEGER NOT NULL,
   PRIMARY KEY(Id_reforestation_detail),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species),
   FOREIGN KEY(Id_reforestation) REFERENCES reforestation(Id_reforestation)
);

CREATE TABLE plantation_block(
   Id_plantation_block SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   name VARCHAR(50)  NOT NULL,
   width NUMERIC(15,2)  NOT NULL,
   length NUMERIC(15,2)  NOT NULL,
   nb_sub_plot INTEGER  NOT NULL,
   geom GEOMETRY(Polygon, 4336) NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_zone INTEGER NOT NULL,
   PRIMARY KEY(Id_plantation_block),
   FOREIGN KEY(Id_zone) REFERENCES zone(Id_zone)
);

CREATE TABLE sub_plot(
   Id_sub_plot SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   name VARCHAR(50)  NOT NULL,
   width NUMERIC(15,2)  NOT NULL,
   length NUMERIC(15,2)  NOT NULL,
   location GEOMETRY(Point, 4326),
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_plantation_block INTEGER NOT NULL,
   PRIMARY KEY(Id_sub_plot),
   FOREIGN KEY(Id_plantation_block) REFERENCES plantation_block(Id_plantation_block)
);

CREATE TABLE plantation(
   Id_plantation SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   diameter NUMERIC(15,2)   NOT NULL,
   height NUMERIC(15,2)   NOT NULL,
   carbon_sequestered NUMERIC(15,2)   NOT NULL,
   image VARCHAR(100)  NOT NULL,
   date_plantation DATE NOT NULL,
   plant_number VARCHAR(50)  NOT NULL,
   status BOOLEAN NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_species INTEGER NOT NULL,
   Id_sub_plot INTEGER NOT NULL,
   PRIMARY KEY(Id_plantation),
   FOREIGN KEY(Id_species) REFERENCES species(Id_species),
   FOREIGN KEY(Id_sub_plot) REFERENCES sub_plot(Id_sub_plot)
);

CREATE TABLE planting_monitoring(
   Id_planting_monitoring SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   diameter NUMERIC(15,2)   NOT NULL,
   height NUMERIC(15,2)   NOT NULL,
   density NUMERIC(15,2)   NOT NULL,
   carbon_sequestered NUMERIC(15,2)   NOT NULL,
   image VARCHAR(255)  NOT NULL,
   date_planting_monitoring DATE NOT NULL,
   auto_generation INTEGER,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN,
   Id_plantation INTEGER NOT NULL,
   PRIMARY KEY(Id_planting_monitoring),
   FOREIGN KEY(Id_plantation) REFERENCES plantation(Id_plantation)
);

CREATE TABLE patrol_group(
   Id_patrol_group SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_patrol_group)
);

CREATE TABLE incident_patrol_type(
   Id_incident_patrol_type SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_incident_patrol_type)
);

CREATE TABLE incident_patrol(
   Id_incident_patrol SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   datetime_incident TIMESTAMP NOT NULL,
   description VARCHAR(255) ,
   image VARCHAR(100) ,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_patrol_group INTEGER NOT NULL,
   Id_user INTEGER NOT NULL,
   Id_plantation_block INTEGER NOT NULL,
   Id_severity INTEGER NOT NULL,
   Id_incident_patrol_type INTEGER NOT NULL,
   PRIMARY KEY(Id_incident_patrol),
   FOREIGN KEY(Id_patrol_group) REFERENCES patrol_group(Id_patrol_group),
   FOREIGN KEY(Id_user) REFERENCES users(Id_user),
   FOREIGN KEY(Id_plantation_block) REFERENCES plantation_block(Id_plantation_block),
   FOREIGN KEY(Id_severity) REFERENCES severity(Id_severity),
   FOREIGN KEY(Id_incident_patrol_type) REFERENCES incident_patrol_type(Id_incident_patrol_type)
);

CREATE TABLE observation_patrol_type(
   Id_observation_patrol_type SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_observation_patrol_type)
);

CREATE TABLE observation_pat(
   Id_observation_pat SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   datetime_observsation TIMESTAMP NOT NULL,
   description VARCHAR(255) ,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   Id_observation_patrol_type INTEGER NOT NULL,
   Id_patrol_group INTEGER NOT NULL,
   Id_user INTEGER NOT NULL,
   Id_zone INTEGER NOT NULL,
   PRIMARY KEY(Id_observation_pat),
   FOREIGN KEY(Id_observation_patrol_type) REFERENCES observation_patrol_type(Id_observation_patrol_type),
   FOREIGN KEY(Id_patrol_group) REFERENCES patrol_group(Id_patrol_group),
   FOREIGN KEY(Id_user) REFERENCES users(Id_user),
   FOREIGN KEY(Id_zone) REFERENCES zone(Id_zone)
);


-- Suivi animal
CREATE TABLE category_animal(
   Id_category_animal SERIAL,
   name VARCHAR(50)  NOT NULL,
   PRIMARY KEY(Id_category_animal)
);

CREATE TABLE animal(
   Id_animal SERIAL,
   name VARCHAR(50)  NOT NULL,
   Id_category_animal INTEGER NOT NULL,
   PRIMARY KEY(Id_animal),
   FOREIGN KEY(Id_category_animal) REFERENCES category_animal(Id_category_animal)
);

CREATE TABLE animal_tracking(
   Id_animal_tracking SERIAL,
   uuid UUID DEFAULT gen_random_uuid(),
   date_tracking DATE NOT NULL,
   description VARCHAR(255) ,
   location GEOMETRY(Point, 4326),
   have_seen BOOLEAN NOT NULL,
   Id_plantation_block INTEGER NOT NULL,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN NOT NULL,
   PRIMARY KEY(Id_animal_tracking),
   FOREIGN KEY(Id_plantation_block) REFERENCES plantation_block(Id_plantation_block)
);

CREATE TABLE animal_tracking_detail(
   Id_animal_tracking_detail INTEGER,
   Id_animal INTEGER,
   uuid UUID DEFAULT gen_random_uuid(),
   Id_animal_tracking INTEGER,
   created_at TIMESTAMP,
   updated_at TIMESTAMP,
   is_synced BOOLEAN,
   PRIMARY KEY(Id_animal_tracking_detail),
   FOREIGN KEY(Id_animal) REFERENCES animal(Id_animal),
   FOREIGN KEY(Id_animal_tracking) REFERENCES animal_tracking(Id_animal_tracking)
);