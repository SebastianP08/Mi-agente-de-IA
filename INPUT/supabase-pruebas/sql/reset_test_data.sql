-- =====================================================================
-- Borrar los datos de prueba antes de publicar la tienda de Jaziz.
-- Pegalo en Supabase -> SQL Editor. CORRELO EN DOS PASOS:
--   1) Selecciona solo la parte 1 y dale Run: muestra lo que se va a borrar.
--   2) Si todo cuadra, selecciona la parte 2 y dale Run. NO SE PUEDE DESHACER.
--
-- Que se borra:
--   - TODOS los pedidos (con sus lineas e historial: ON DELETE CASCADE).
--   - TODOS los perfiles de clientes (clientes_practica).
--   - Los productos que NO son de Jaziz (los de prueba de clase: audifonos, silla gamer...).
--   - Las cuentas de login que NO son de administrador (auth.users).
-- Que NO se borra:
--   - Los 17 productos de Jaziz (Img_url de sebastianp08.github.io/Jaziz) -> stock vuelve a 1.
--   - Las cuentas de administrador (admin_practica) y sus logins.
--
-- Orden: primero pedidos (pedidos.cliente_id y detalles.producto_id son RESTRICT:
-- no dejan borrar un cliente o producto que tenga pedidos).
-- =====================================================================


-- ===================== PARTE 1: VER (no borra nada) =====================
select 'pedidos' as que, count(*) as filas from pedidos
union all select 'clientes', count(*) from clientes_practica
union all select 'productos que NO son de Jaziz', count(*) from productos_practica
  where coalesce("Img_url", '') not like 'https://sebastianp08.github.io/Jaziz/%'
union all select 'productos de Jaziz (se quedan)', count(*) from productos_practica
  where "Img_url" like 'https://sebastianp08.github.io/Jaziz/%'
union all select 'cuentas de login que NO son admin', count(*) from auth.users
  where id not in (select id from admin_practica)
union all select 'cuentas admin (se quedan)', count(*) from admin_practica;

-- Productos que se van a borrar (revisa que ninguno sea de Jaziz):
select id, nombre, "Img_url" from productos_practica
where coalesce("Img_url", '') not like 'https://sebastianp08.github.io/Jaziz/%'
order by id;


-- ===================== PARTE 2: BORRAR (no se puede deshacer) =====================
-- begin/commit: o se borra todo, o nada (si algo falla, no queda a medias).
begin;

delete from pedidos;                    -- arrastra detalles_pedidos e historial_estados_pedido

delete from clientes_practica;

delete from productos_practica
where coalesce("Img_url", '') not like 'https://sebastianp08.github.io/Jaziz/%';

-- Stock provisional de las piezas de Jaziz (1 unidad cada una, como en seed_jaziz_products.sql).
-- Si ya pusiste el stock real desde el admin, borra esta linea antes de correr.
update productos_practica set unidades = 1
where "Img_url" like 'https://sebastianp08.github.io/Jaziz/%';

delete from auth.users
where id not in (select id from admin_practica);

commit;

-- Las fotos de perfil (bucket "avatares") no se pueden borrar con SQL: Supabase pide usar
-- Storage. Borralas en Supabase -> Storage -> avatares (selecciona las carpetas -> Delete).


-- ---------- Comprobar ----------
-- Debe quedar: 0 pedidos, 0 clientes, 17 productos, solo las cuentas admin.
select 'pedidos' as que, count(*) as filas from pedidos
union all select 'clientes', count(*) from clientes_practica
union all select 'productos', count(*) from productos_practica
union all select 'cuentas de login', count(*) from auth.users;
