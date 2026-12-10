-- Configuración fija del sitio de Wiki.js (Administration → General y Storage → Configuration).
-- Solo pisa estas claves; el resto de la configuración del sitio (menú, tema, etc.) no se toca.
-- El idioma queda en el inglés por defecto de Wiki.js.

UPDATE wiki.sites
SET config = config
  -- General → Site Title
  || jsonb_build_object('title', 'Órbita')
  -- Storage → Configuration
  || jsonb_build_object('storage', coalesce(config->'storage', '{}'::jsonb) || jsonb_build_object(
       'localePrefix', false,      -- Add Locale Prefix: no
       'stripLeadingH1', true,     -- Strip Leading H1 and Use as Page Title: sí
       'mapReadmeToHome', false,   -- Map README to Home: no (la portada es home.json)
       'syncInterval', '1m'        -- Sync Interval: 1 minuto
     ))
  -- General → Features: la wiki solo guarda lo que vive como archivo en el repositorio,
  -- y los comentarios, las notas en vivo y el glosario solo se guardan en la base de datos.
  || jsonb_build_object('features', coalesce(config->'features', '{}'::jsonb) || jsonb_build_object(
       'comments', false,          -- Allow Comments
       'liveNotes', false,         -- Allow Live Notes
       'glossary', false,          -- Glossary
       'glossaryAutoLink', false   -- Link Glossary Terms
     ));
