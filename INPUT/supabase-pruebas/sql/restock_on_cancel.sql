-- =====================================================================
-- Devolver el stock al cancelar un pedido: pegalo en Supabase -> SQL Editor -> Run.
-- Se puede correr varias veces (create or replace / drop trigger if exists).
--
-- Problema: confirmar_pedido descuenta unidades, pero cancelar no las devolvia.
-- Con 1 unidad por pieza, un pedido cancelado dejaba el producto "Agotado" para siempre.
--
-- Regla (decidida el 2026-12-12):
--   confirmado -> cancelado : se devuelven las unidades
--   enviado    -> cancelado : se devuelven las unidades (devolucion / no se pudo entregar)
--   carrito    -> cancelado : NO (el carrito nunca desconto stock)
--   entregado  -> nada      : entregado es final (trigger_order_status.sql no deja cancelarlo)
--
-- Se apoya en trigger_order_status.sql, que valida las transiciones.
-- =====================================================================

-- security definer: el admin cambia el estado, pero quien suma las unidades es la funcion
-- (asi no depende de los permisos de quien cancela).
create or replace function public.devolver_stock_al_cancelar()
returns trigger
language plpgsql
security definer
set search_path = public
as $fn$
begin
  update productos_practica p
     set unidades = coalesce(p.unidades, 0) + d.cantidad
    from detalles_pedidos d
   where d.pedido_id = new.id
     and p.id = d.producto_id;
  return new;
end;
$fn$;

-- Nadie la llama directo: solo el trigger.
revoke all on function public.devolver_stock_al_cancelar() from public, anon, authenticated;

drop trigger if exists pedidos_devolver_stock on public.pedidos;
create trigger pedidos_devolver_stock
after update of estado on public.pedidos
for each row
when (new.estado = 'cancelado' and old.estado in ('confirmado', 'enviado'))
execute function public.devolver_stock_al_cancelar();


-- ---------- Comprobar ----------
-- Debe salir pedidos_devolver_stock junto a los triggers que ya existian.
select tgname as trigger_name
from pg_trigger
where tgrelid = 'public.pedidos'::regclass and not tgisinternal
order by tgname;

-- Prueba manual (opcional): en el admin cancela un pedido confirmado y revisa que las
-- unidades de sus productos subieron en "Productos".
