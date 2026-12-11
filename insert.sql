-- Exemple d'insertion de coordonnée en GeoJSON dans SQLite/PostgreSQL

-- Geometry de type Point
-- SQLite
INSERT INTO site (name, location) 
VALUES ('Site A', '{"type":"Point","coordinates":[47.5,-18.9]}');
-- PostgreSQL
INSERT INTO site (name, location)
VALUES ('Site B', ST_SetSRID(ST_GeomFromGeoJSON('{"type":"Point","coordinates":[47.5,-18.9]}'), 4326));

-- Geometry de type polygon
-- SQLite
INSERT INTO site (name, location)
VALUES ('Zone 1', '{"type":"Polygon","coordinates":[[[47.5,-18.9],[47.6,-18.9],[47.6,-18.8],[47.5,-18.8],[47.5,-18.9]]]}');
-- PostgreSQL
INSERT INTO site (name, location)
VALUES ('Zone 1', ST_SetSRID(ST_GeomFromGeoJSON('{"type":"Polygon","coordinates":[[[47.5,-18.9],[47.6,-18.9],[47.6,-18.8],[47.5,-18.8],[47.5,-18.9]]]}'), 4326));
