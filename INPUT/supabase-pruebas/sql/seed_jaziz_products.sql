-- =====================================================================
-- Productos de Jaziz -> productos_practica. Pegalo en Supabase -> SQL Editor -> Run.
-- Generado desde datos/productos.js del repo de Jaziz (17 productos).
--
-- Valores provisionales (2026-12-12): precio 40000 COP y 1 unidad cada uno,
-- sin descuento. Los precios reales se cambian despues (admin.html o un UPDATE).
-- Img_url apunta a las fotos publicadas en https://sebastianp08.github.io/Jaziz/
--
-- Se puede correr varias veces: solo inserta los productos cuyo nombre
-- todavia no existe en la tabla (no duplica ni pisa cambios).
-- =====================================================================

insert into productos_practica (nombre, descripcion, precio, unidades, descuento, disponible, categorias, "Img_url")
select v.nombre, v.descripcion, v.precio, v.unidades, v.descuento, v.disponible, v.categorias, v.img_url
from (values
  ('Collar Cisnes Fusia', 'Collar Cisnes Fusia es un collar elaborado a mano, con detalles que iluminan cualquier look. Cada pieza es única: puede tener pequeñas variaciones propias del trabajo artesanal.', 40000, 1, 0, true, '["Collares"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Collar-principal.webp'),
  ('Brazalete Aura', 'Brazalete Aura está tejido a mano con piedras murano y miyuki. Un diseño delicado que ilumina tu muñeca y combina con tus looks de todos los días. Los componentes metálicos son de acero inoxidable.', 40000, 1, 0, true, '["Brazalete Aura"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-aura.webp'),
  ('Brazalete Rosa', 'Brazalete Rosa hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-rosa.webp'),
  ('Brazalete Rojo', 'Brazalete Rojo hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-rojo.webp'),
  ('Brazalete Fucsia', 'Brazalete Fucsia hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-colmena.webp'),
  ('Brazalete Uva', 'Brazalete Uva hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-uva.webp'),
  ('Brazalete Naranja', 'Brazalete Naranja hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-naranja.webp'),
  ('Brazalete Miel', 'Brazalete Miel hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-miel.webp'),
  ('Brazalete Café', 'Brazalete Café hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-cafe.webp'),
  ('Brazalete Amarillo', 'Brazalete Amarillo hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-amarillo.webp'),
  ('Brazalete Turquesa Mate', 'Brazalete Turquesa Mate hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-mate.webp'),
  ('Brazalete Rey', 'Brazalete Rey hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-rey.webp'),
  ('Brazalete Manzana', 'Brazalete Manzana hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-manzana.webp'),
  ('Brazalete Militar', 'Brazalete Militar hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-militar.webp'),
  ('Brazalete Plateado', 'Brazalete Plateado hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-plateada.webp'),
  ('Brazalete Boreal', 'Brazalete Boreal hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-boreal.webp'),
  ('Brazalete Negro', 'Brazalete Negro hace parte de la colección Colmena: un brazalete tejido a mano con piedras murano y miyuki que conservan su color y su brillo. Los componentes metálicos son de acero inoxidable. Cada pieza es única y puede variar ligeramente de la foto.', 40000, 1, 0, true, '["Brazalete Colmena"]'::json, 'https://sebastianp08.github.io/Jaziz/Imagenes/Brazalete-negra.webp')
) as v(nombre, descripcion, precio, unidades, descuento, disponible, categorias, img_url)
where not exists (
  select 1 from productos_practica p where p.nombre = v.nombre
);

-- ---------- Comprobar ----------
-- Deben salir los 17 productos de Jaziz.
select id, nombre, precio, unidades, disponible, categorias
from productos_practica
where "Img_url" like 'https://sebastianp08.github.io/Jaziz/%'
order by id;
