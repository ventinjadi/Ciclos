begin;
create table if not exists public.ciclos_diario (
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 dia date not null,
 registro jsonb not null default '{}'::jsonb check (jsonb_typeof(registro)='object'),
 primary key(user_id,dia)
);
alter table public.ciclos_diario enable row level security;
revoke all on public.ciclos_diario from public, anon, authenticated;
grant select, insert, update, delete on public.ciclos_diario to authenticated;
drop policy if exists ciclos_proprio on public.ciclos_diario;
create policy ciclos_proprio on public.ciclos_diario for all to authenticated
 using ((select auth.uid()) = user_id)
 with check ((select auth.uid()) = user_id);
commit;