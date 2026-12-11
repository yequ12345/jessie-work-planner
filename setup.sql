create table if not exists public.planner_state (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null check (jsonb_typeof(payload) = 'object'),
 revision bigint not null default 1 check (revision > 0)
);
alter table public.planner_state enable row level security;
revoke all on public.planner_state from anon, authenticated;
grant select, insert, update on public.planner_state to authenticated;
drop policy if exists planner_select_own on public.planner_state;
create policy planner_select_own on public.planner_state for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists planner_insert_own on public.planner_state;
create policy planner_insert_own on public.planner_state for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists planner_update_own on public.planner_state;
create policy planner_update_own on public.planner_state for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
