-- Les applications intégrées à Univers utilisent la session centrale.
-- Les données restent cloisonnées par propriétaire; le slug ne sert qu'à classer les données.
drop policy if exists "app_records_select_own_authorized_app" on public.app_records;
drop policy if exists "app_records_insert_own_authorized_app" on public.app_records;
drop policy if exists "app_records_update_own_authorized_app" on public.app_records;
drop policy if exists "app_records_delete_own_authorized_app" on public.app_records;

create policy "app_records_select_central_owner" on public.app_records
for select to authenticated using (owner_id = (select auth.uid()));
create policy "app_records_insert_central_owner" on public.app_records
for insert to authenticated with check (owner_id = (select auth.uid()));
create policy "app_records_update_central_owner" on public.app_records
for update to authenticated using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));
create policy "app_records_delete_central_owner" on public.app_records
for delete to authenticated using (owner_id = (select auth.uid()));

drop policy if exists "app_preferences_select_own_authorized_app" on public.app_preferences;
drop policy if exists "app_preferences_insert_own_authorized_app" on public.app_preferences;
drop policy if exists "app_preferences_update_own_authorized_app" on public.app_preferences;
drop policy if exists "app_preferences_delete_own_authorized_app" on public.app_preferences;

create policy "app_preferences_select_central_owner" on public.app_preferences
for select to authenticated using (owner_id = (select auth.uid()));
create policy "app_preferences_insert_central_owner" on public.app_preferences
for insert to authenticated with check (owner_id = (select auth.uid()));
create policy "app_preferences_update_central_owner" on public.app_preferences
for update to authenticated using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));
create policy "app_preferences_delete_central_owner" on public.app_preferences
for delete to authenticated using (owner_id = (select auth.uid()));

drop policy if exists "storage_file_index_authorized_app_all" on public.storage_file_index;
create policy "storage_file_index_central_owner_all" on public.storage_file_index
for all to authenticated
using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));
