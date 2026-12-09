-- Existing Edge Functions for status checks, bus selection and question rounds
-- verify the caller's current role with a server-side profiles lookup.
-- Hosted projects already allow this read through a broader service-role grant.
grant select (user_id, role) on public.profiles to service_role;
