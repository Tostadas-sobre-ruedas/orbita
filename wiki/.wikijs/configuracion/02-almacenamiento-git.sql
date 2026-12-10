-- Destino de almacenamiento Git (Administration → Storage → Git): lee y escribe en el repositorio:
-- el monorepo de Órbita, que el contenedor de Wiki.js monta en /repos/orbita.

UPDATE wiki.storage
SET "isEnabled" = true,
    config = config || jsonb_build_object(
      'authType', 'basic',               -- Authentication Type: Basic, sin usuario ni contraseña
      'basicUsername', '',
      'basicPassword', '',
      'repoUrl', '/repos/orbita',        -- Repository URI
      'branch', :'rama',                 -- Branch: WIKI_BRANCH del compose (main por defecto)
      'syncMode', 'sync',                -- Sync Direction: Sync (lee y escribe)
      'defaultName', 'Wiki.js Órbita',   -- Autor de los commits sin usuario
      'defaultEmail', 'wiki@orbita.local'
    )
WHERE module = 'git';
