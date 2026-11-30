BEGIN;
GRANT UPDATE (receiver, amount, method), DELETE ON public.payments TO authenticated;
DROP POLICY IF EXISTS payment_update_own_v19 ON public.payments;
CREATE POLICY payment_update_own_v19 ON public.payments FOR UPDATE TO authenticated
USING (sender = auth.uid() AND public.is_member(trip_id))
WITH CHECK (sender = auth.uid() AND public.is_member(trip_id));
DROP POLICY IF EXISTS payment_delete_own_v19 ON public.payments;
CREATE POLICY payment_delete_own_v19 ON public.payments FOR DELETE TO authenticated
USING (sender = auth.uid() AND public.is_member(trip_id));
COMMIT;
