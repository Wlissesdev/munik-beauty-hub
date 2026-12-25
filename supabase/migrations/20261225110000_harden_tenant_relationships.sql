-- Enforce tenant ownership of referenced records, not only the row's user_id.
-- This prevents a user from creating appointments/history that point to another salon's clients or services.

DROP POLICY IF EXISTS "Users can insert own appointments" ON public.appointments;
DROP POLICY IF EXISTS "Users can update own appointments" ON public.appointments;

CREATE POLICY "Users can insert own appointments"
ON public.appointments
FOR INSERT
TO authenticated
WITH CHECK (
  auth.uid() = user_id
  AND EXISTS (
    SELECT 1 FROM public.clients c
    WHERE c.id = client_id AND c.user_id = auth.uid()
  )
  AND EXISTS (
    SELECT 1 FROM public.services s
    WHERE s.id = service_id AND s.user_id = auth.uid()
  )
);

CREATE POLICY "Users can update own appointments"
ON public.appointments
FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (
  auth.uid() = user_id
  AND EXISTS (
    SELECT 1 FROM public.clients c
    WHERE c.id = client_id AND c.user_id = auth.uid()
  )
  AND EXISTS (
    SELECT 1 FROM public.services s
    WHERE s.id = service_id AND s.user_id = auth.uid()
  )
);

DROP POLICY IF EXISTS "Users can insert own history" ON public.service_history;
DROP POLICY IF EXISTS "Users can update own history" ON public.service_history;

CREATE POLICY "Users can insert own history"
ON public.service_history
FOR INSERT
TO authenticated
WITH CHECK (
  auth.uid() = user_id
  AND EXISTS (
    SELECT 1 FROM public.clients c
    WHERE c.id = client_id AND c.user_id = auth.uid()
  )
  AND EXISTS (
    SELECT 1 FROM public.services s
    WHERE s.id = service_id AND s.user_id = auth.uid()
  )
  AND (
    appointment_id IS NULL
    OR EXISTS (
      SELECT 1 FROM public.appointments a
      WHERE a.id = appointment_id AND a.user_id = auth.uid()
    )
  )
);

CREATE POLICY "Users can update own history"
ON public.service_history
FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (
  auth.uid() = user_id
  AND EXISTS (
    SELECT 1 FROM public.clients c
    WHERE c.id = client_id AND c.user_id = auth.uid()
  )
  AND EXISTS (
    SELECT 1 FROM public.services s
    WHERE s.id = service_id AND s.user_id = auth.uid()
  )
  AND (
    appointment_id IS NULL
    OR EXISTS (
      SELECT 1 FROM public.appointments a
      WHERE a.id = appointment_id AND a.user_id = auth.uid()
    )
  )
);
