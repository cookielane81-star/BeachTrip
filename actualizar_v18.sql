-- Ejecutar en el proyecto existente. No modifica ni elimina registros.
begin;
grant delete on public.expenses to authenticated;
drop policy if exists expense_delete_own_v18 on public.expenses;
create policy expense_delete_own_v18 on public.expenses for delete to authenticated using (buyer = auth.uid() and public.is_member(trip_id));
commit;
