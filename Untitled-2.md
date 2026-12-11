1. Formulaires app mobile / suivi pépinière
    - Login (email, mot de passe)
    - Saisie stock (date, espèce, quantité en kg)
    - Saisie pots (date, parcelle, nombre)
    - Saisie semis (date, parcelle, espèce, nombre)
    - Saisie germination (date, parcelle, espèce, semis, nombre)
    - Saisie survie (date, parcelle, espèce, semis, nombre)

2. Tableau de bord 



_______________________________________________________________________



3. Les tables besoins:
- Role (idRole, name)
- Person (idPerson, name, email, phone_number, address, idRole)
- Users (idUser, password, idPerson)
- Coordinate (idCoordinate, laitude, longitude)
- Site (idSite, name, idCoordonnee)
- Site_member (idSite, idMember)
- Species_Type (idSpecies_type, name)
- Species (idSpecies, name_fr, name_en, name_mg, name_scientific, idType)
- Species_site (idSite, idSpecies)
- Pointing (idPointing, date_pointing, idPerson)
- Pointing_detail (idPointing_detail, idPointing, time_pointing, is_entree)
- Task (idTask, name)
- Task_execution (idPointing, idTask)
- Plot (idPlot, name, width, heigth)
- Pot (idPot, size)
- Capacity_plot (idCapacity, idPlot, idPot, quantity)
- Stock (idStock, idSpecies, date, quantity, is_in)
- Plotting (idPlotting, rank, datePlotting, idSpecies, idPlot, quantity)
- Germination (idGermination, dateGermination, idPlotting, quantity)
- Germination_time (idGermination_time, day_first, day_last)
- Survival (idSurvie, dateSurvival, idPlotting, quantity)
- Nursery_event (idEvent, datetime_event, idSite, title, description, idUser, created_at)
- Nursery_observation (idObservation, datetime_observation, idSite, idSpecies, description, image, idUser)
- Nursery_incident (idIncident, datetime_incident, idSite, idType_incident, idSeverity, description, image, idUser, created_at)
