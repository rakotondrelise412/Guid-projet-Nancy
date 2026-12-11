CREATE OR REPLACE VIEW v_site_summary AS
WITH 
stats_plots AS (
    SELECT 
        p.id_site, 
        COUNT(DISTINCT p.id_plot) as count_plot,
        COALESCE(SUM(pc.quantity), 0) as total_capacity
    FROM plot p
    LEFT JOIN plot_capacity pc ON pc.id_plot = p.id_plot AND pc.is_active = true
    GROUP BY p.id_site
),
stats_species AS (
    SELECT 
        id_site, 
        COUNT(id_species_site) as count_species
    FROM species_site
    WHERE is_actu = true
    GROUP BY id_site
),
stats_growth AS (
    SELECT 
        p.id_site,
        SUM(COALESCE(g.total_germ, 0) - COALESCE(d.total_death, 0)) as total_plants_growing
    FROM plot p
    JOIN plotting pl ON pl.id_plot = p.id_plot AND pl.is_active = true
    LEFT JOIN (
        SELECT id_plotting, SUM(quantity) as total_germ 
        FROM germination GROUP BY id_plotting
    ) g ON g.id_plotting = pl.id_plotting
    LEFT JOIN (
        SELECT id_plotting, SUM(quantity) as total_death 
        FROM plant_death GROUP BY id_plotting
    ) d ON d.id_plotting = pl.id_plotting
    GROUP BY p.id_site
)
SELECT
    s.id_site,
    s.name,
    ST_X(s.location) as longitude,
    ST_Y(s.location) as latitude,
    COALESCE(sp.count_plot, 0) as count_plot,
    COALESCE(sp.total_capacity, 0) as total_capacity,
    COALESCE(ss.count_species, 0) as count_species,
    COALESCE(sg.total_plants_growing, 0) as total_plants_growing
FROM site s
LEFT JOIN stats_plots sp ON s.id_site = sp.id_site
LEFT JOIN stats_species ss ON s.id_site = ss.id_site
LEFT JOIN stats_growth sg ON s.id_site = sg.id_site;


CREATE OR REPLACE VIEW v_stat_species AS
SELECT
    ss.id_species_site,
    ss.id_species,
    ss.id_site,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name,
    s.density,
    t.name AS species_type,
    COALESCE(SUM(p.quantity), 0) AS count_plotting,
    COALESCE(SUM(g.total_germ), 0) AS count_germinated,
    COALESCE(SUM(p.quantity), 0) - COALESCE(SUM(g.total_germ), 0) AS count_not_germinated,
    COALESCE(SUM(g.total_germ), 0) - COALESCE(SUM(d.total_dead), 0) AS count_plants_growing,
    COALESCE(SUM(d.total_dead), 0) AS count_plants_death
FROM species_site ss
LEFT JOIN species s ON ss.id_species = s.id_species
LEFT JOIN species_type t ON t.id_species_type = s.id_species_type

LEFT JOIN (
    SELECT
        p.id_plotting,
        p.id_species,
        p.quantity,
        pl.id_site
    FROM plotting p
    JOIN plot pl ON pl.id_plot = p.id_plot
    WHERE p.is_active = true
) p ON p.id_species = ss.id_species AND p.id_site = ss.id_site

LEFT JOIN (
    SELECT
        id_plotting,
        COALESCE(SUM(quantity), 0) AS total_germ
    FROM germination
    GROUP BY id_plotting
) g ON g.id_plotting = p.id_plotting

LEFT JOIN (
    SELECT
        id_plotting,
        COALESCE(SUM(quantity), 0) AS total_dead
    FROM plant_death
    GROUP BY id_plotting
) d ON d.id_plotting = p.id_plotting

GROUP BY 
    ss.id_species_site,
    ss.id_species, 
    ss.id_site,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name,
    s.density,
    t.name;


CREATE OR REPLACE FUNCTION fn_global_view_sites(p_id_site INTEGER, p_year INTEGER)
RETURNS TABLE (
    total_capacity BIGINT,
    total_plants_growing BIGINT,
    total_autochtone BIGINT,
    total_plant_autochtone BIGINT,
    total_not_autochtone BIGINT,
    total_plant_not_autochtone BIGINT
)
AS $$
BEGIN

RETURN QUERY
SELECT
    COALESCE(SUM(pc.quantity), 0) AS total_capacity,

    COALESCE(SUM(g.quantity), 0) - COALESCE(SUM(d.quantity), 0) AS total_plants_growing,

    COALESCE(COUNT(DISTINCT CASE 
        WHEN lower(st.name) LIKE 'Autochtone' 
        THEN sp.id_species END), 0)
        AS total_autochtone,

    COALESCE(SUM(CASE 
        WHEN lower(st.name) LIKE 'Autochtone' 
        THEN COALESCE(g.quantity, 0) - COALESCE(d.quantity, 0)
        ELSE 0 END), 0)
        AS total_plant_autochtone,

    COALESCE(COUNT(DISTINCT CASE 
        WHEN lower(st.name) NOT LIKE 'Non-Autochtone' 
        THEN sp.id_species END), 0)
        AS total_not_autochtone,

    COALESCE(SUM(CASE 
        WHEN lower(st.name) NOT LIKE 'Non-Autochtone' 
        THEN COALESCE(g.quantity, 0) - COALESCE(d.quantity, 0)
        ELSE 0 END), 0)
        AS total_plant_not_autochtone

FROM site s
LEFT JOIN plot p ON p.id_site = s.id_site
LEFT JOIN plot_capacity pc ON pc.id_plot = p.id_plot AND pc.is_active = true
LEFT JOIN plotting pl ON pl.id_plot = p.id_plot AND pl.is_active = true
LEFT JOIN species sp ON sp.id_species = pl.id_species
LEFT JOIN species_type st ON st.id_species_type = sp.id_species_type
LEFT JOIN germination g ON g.id_plotting = pl.id_plotting
LEFT JOIN plant_death d ON d.id_plotting = pl.id_plotting

WHERE (p_id_site = 0 OR s.id_site = p_id_site) AND (p_year = 0 OR EXTRACT(YEAR FROM pl.date_plotting) = p_year);

END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION fn_global_stat_species(p_id_site INTEGER, p_year INTEGER)
RETURNS TABLE (
    id_species INT,
    mg_name VARCHAR,
    fr_name VARCHAR,
    en_name VARCHAR,
    scientific_name VARCHAR,
    density NUMERIC,
    species_type VARCHAR,
    total_plotting BIGINT,
    total_germinated BIGINT,
    total_not_germinated BIGINT,
    total_plant_growing BIGINT,
    total_plant_death BIGINT,
    germination_rate NUMERIC(6,2),
    survival_rate NUMERIC(6,2)
)
AS $$
BEGIN
  RETURN QUERY
  SELECT
    s.id_species,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name,
    s.density::numeric AS density,
    t.name AS species_type,

    COALESCE((SUM(p.quantity))::bigint, 0) AS total_plotting,
    COALESCE((SUM(g.total_germ))::bigint, 0) AS total_germinated,
    COALESCE((SUM(p.quantity))::bigint, 0) - COALESCE((SUM(g.total_germ))::bigint, 0) AS total_not_germinated,
    COALESCE((SUM(g.total_germ))::bigint, 0) - COALESCE((SUM(d.total_dead))::bigint, 0) AS total_plant_growing,
    COALESCE((SUM(d.total_dead))::bigint, 0) AS total_plant_death,

    CASE
      WHEN COALESCE(SUM(p.quantity),0) > 0
      THEN ROUND( (SUM(g.total_germ)::numeric * 100.0) / SUM(p.quantity)::numeric, 2 )
      ELSE 0::numeric
    END AS germination_rate,

    CASE
      WHEN COALESCE(SUM(g.total_germ),0) > 0
      THEN ROUND( ((SUM(g.total_germ) - SUM(d.total_dead))::numeric * 100.0) / SUM(g.total_germ)::numeric, 2 )
      ELSE 0::numeric
    END AS survival_rate

  FROM species_site ss
  LEFT JOIN species s ON ss.id_species = s.id_species
  LEFT JOIN species_type t ON t.id_species_type = s.id_species_type

  LEFT JOIN (
    SELECT
      plg.id_plotting,
      plg.id_species,
      plg.quantity,
      plg.date_plotting,
      pt.id_site
    FROM plotting plg
    JOIN plot pt ON pt.id_plot = plg.id_plot
    WHERE plg.is_active = true
      AND (p_year = 0 OR EXTRACT(YEAR FROM plg.date_plotting) = p_year)
  ) p ON p.id_species = ss.id_species AND p.id_site = ss.id_site

  LEFT JOIN (
    SELECT id_plotting, COALESCE(SUM(quantity),0) AS total_germ
    FROM germination
    GROUP BY id_plotting
  ) g ON g.id_plotting = p.id_plotting

  LEFT JOIN (
    SELECT id_plotting, COALESCE(SUM(quantity),0) AS total_dead
    FROM plant_death
    GROUP BY id_plotting
  ) d ON d.id_plotting = p.id_plotting

  WHERE (p_id_site = 0 OR ss.id_site = p_id_site)

  GROUP BY
    s.id_species,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name,
    s.density,
    t.name

  ORDER BY s.id_species;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION fn_stat_rate(p_id_site INTEGER, p_year INTEGER)
RETURNS TABLE (
    id_species INT,
    mg_name VARCHAR,
    fr_name VARCHAR,
    en_name VARCHAR,
    scientific_name VARCHAR,
    germination_rate NUMERIC(6,2),
    survival_rate NUMERIC(6,2)
)
AS $$
BEGIN
  RETURN QUERY
  SELECT
    s.id_species,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name,

    CASE
      WHEN COALESCE(SUM(p.quantity),0) > 0
      THEN ROUND( (SUM(g.total_germ)::numeric * 100.0) / SUM(p.quantity)::numeric, 2 )
      ELSE 0::numeric
    END AS germination_rate,

    CASE
      WHEN COALESCE(SUM(g.total_germ),0) > 0
      THEN ROUND( ((SUM(g.total_germ) - SUM(d.total_dead))::numeric * 100.0) / SUM(g.total_germ)::numeric, 2 )
      ELSE 0::numeric
    END AS survival_rate

  FROM species_site ss
  LEFT JOIN species s ON ss.id_species = s.id_species

  LEFT JOIN (
    SELECT
      plg.id_plotting,
      plg.id_species,
      plg.quantity,
      plg.date_plotting,
      pt.id_site
    FROM plotting plg
    JOIN plot pt ON pt.id_plot = plg.id_plot
    WHERE plg.is_active = true
      AND (p_year = 0 OR EXTRACT(YEAR FROM plg.date_plotting) = p_year)
  ) p ON p.id_species = ss.id_species AND p.id_site = ss.id_site

  LEFT JOIN (
    SELECT id_plotting, COALESCE(SUM(quantity),0) AS total_germ
    FROM germination
    GROUP BY id_plotting
  ) g ON g.id_plotting = p.id_plotting

  LEFT JOIN (
    SELECT id_plotting, COALESCE(SUM(quantity),0) AS total_dead
    FROM plant_death
    GROUP BY id_plotting
  ) d ON d.id_plotting = p.id_plotting

  WHERE (p_id_site = 0 OR ss.id_site = p_id_site)

  GROUP BY
    s.id_species,
    s.mg_name,
    s.fr_name,
    s.en_name,
    s.scientific_name

  ORDER BY s.id_species;
END;
$$ LANGUAGE plpgsql;
