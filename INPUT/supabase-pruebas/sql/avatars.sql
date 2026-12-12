-- =====================================================================
-- Foto de perfil de las clientas: pegalo en Supabase -> SQL Editor -> Run.
-- Se puede correr varias veces (if not exists / on conflict / drop policy if exists).
--
-- Que hace:
--   1. Columna foto_url en clientes_practica (la URL publica de la foto).
--   2. Bucket "avatares" en Storage: publico para LEER (la foto se ve en la web),
--      maximo 2 MB, solo imagenes jpg, png o webp.
--   3. Politicas: cada clienta solo sube, cambia o borra archivos dentro de SU
--      carpeta: avatares/<su uuid>/... (la carpeta = auth.uid()).
--
-- Desde el JS (cuenta.js de Jaziz):
--   db.storage.from('avatares').upload(`${uid}/avatar.webp`, archivo, { upsert: true })
--   db.from('clientes_practica').update({ foto_url }).eq('id', uid)
-- =====================================================================


-- ---------- 1. Columna ----------
alter table clientes_practica add column if not exists foto_url text;

-- La clienta puede cambiar su foto_url (igual que nombre, telefono y direccion).
-- La politica editar_mi_perfil ya limita a su propia fila.
grant update (foto_url) on clientes_practica to authenticated;


-- ---------- 2. Bucket ----------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('avatares', 'avatares', true, 2097152, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
  set public = excluded.public,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;


-- ---------- 3. Politicas sobre storage.objects ----------
-- (storage.foldername(name))[1] = la primera carpeta de la ruta del archivo.
-- upsert (reemplazar la foto) necesita insert + select + update.

drop policy if exists "avatares_ver_propia" on storage.objects;
create policy "avatares_ver_propia" on storage.objects
  for select to authenticated
  using ( bucket_id = 'avatares' and (storage.foldername(name))[1] = (select auth.uid())::text );

drop policy if exists "avatares_subir_propia" on storage.objects;
create policy "avatares_subir_propia" on storage.objects
  for insert to authenticated
  with check ( bucket_id = 'avatares' and (storage.foldername(name))[1] = (select auth.uid())::text );

drop policy if exists "avatares_cambiar_propia" on storage.objects;
create policy "avatares_cambiar_propia" on storage.objects
  for update to authenticated
  using ( bucket_id = 'avatares' and (storage.foldername(name))[1] = (select auth.uid())::text )
  with check ( bucket_id = 'avatares' and (storage.foldername(name))[1] = (select auth.uid())::text );

drop policy if exists "avatares_borrar_propia" on storage.objects;
create policy "avatares_borrar_propia" on storage.objects
  for delete to authenticated
  using ( bucket_id = 'avatares' and (storage.foldername(name))[1] = (select auth.uid())::text );


-- ---------- 4. Comprobar ----------
-- Debe salir: el bucket (public = true) y 4 politicas avatares_*.
select id, public, file_size_limit, allowed_mime_types from storage.buckets where id = 'avatares';

select policyname, cmd from pg_policies
where schemaname = 'storage' and tablename = 'objects' and policyname like 'avatares_%'
order by cmd;
