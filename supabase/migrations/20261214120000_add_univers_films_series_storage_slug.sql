-- Autoriser Univers Films et séries dans le catalogue central des fichiers.
-- Les fichiers restent dans le bucket commun mon-univers ; aucun bucket applicatif n'est créé.
alter table public.storage_file_index
  drop constraint if exists storage_file_index_app_slug_check;

alter table public.storage_file_index
  add constraint storage_file_index_app_slug_check
  check (app_slug = any (array[
    'mon-univers'::text,
    'mon-nuage'::text,
    'ma-gestion-web'::text,
    'ma-musique'::text,
    'espace-creatif'::text,
    'mon-univers-agenda'::text,
    'nave-messagerie'::text,
    'nave-navigateur'::text,
    'univers-films-series'::text
  ]));