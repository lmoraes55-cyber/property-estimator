-- Fixes two Supabase advisor findings, both perf-only (no behavior change):
--
-- 1. auth_rls_initplan: auth.uid() in a policy's USING/WITH CHECK is
--    re-evaluated per row. Wrapping it as (select auth.uid()) lets Postgres
--    evaluate it once per query instead.
--
-- 2. multiple_permissive_policies: public.properties has both a blanket
--    "own_properties" ALL policy and three narrower named policies
--    (SELECT/INSERT/DELETE) that assert the exact same condition. Every
--    query pays the cost of evaluating both; the narrower ones are pure
--    duplicates of what own_properties already covers, so they're dropped.

drop policy if exists "Users can delete own properties" on public.properties;
drop policy if exists "Users can insert own properties" on public.properties;
drop policy if exists "Users can read own properties" on public.properties;

drop policy if exists own_properties on public.properties;
create policy own_properties on public.properties
  for all
  using ((select auth.uid()) = user_id);

drop policy if exists own_profile on public.profiles;
create policy own_profile on public.profiles
  for all
  using ((select auth.uid()) = id);

drop policy if exists own_reports on public.saved_reports;
create policy own_reports on public.saved_reports
  for all
  using ((select auth.uid()) = user_id);

drop policy if exists own_requests on public.service_requests;
create policy own_requests on public.service_requests
  for all
  using ((select auth.uid()) = user_id);
