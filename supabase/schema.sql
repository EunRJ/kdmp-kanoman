begin;
  drop publication if exists supabase_realtime;
commit;

drop table if exists public.transactions cascade;
drop table if exists public.opname_history cascade;
drop table if exists public.products cascade;
drop table if exists public.families cascade;
drop table if exists public.settings cascade;

create table public.settings (
  id bigint primary key,
  app_name text,
  logo_url text,
  theme_color text,
  pin_admin text,
  pin_pegawai text,
  updated_at timestamptz default now()
);

create table public.families (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

create table public.products (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

create table public.transactions (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

create table public.opname_history (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

insert into public.settings (id, app_name, logo_url, theme_color, pin_admin, pin_pegawai)
values (1, 'KDMP Kanoman', '', '#b91c1c', '1234', '5678');

alter table public.settings enable row level security;
alter table public.families enable row level security;
alter table public.products enable row level security;
alter table public.transactions enable row level security;
alter table public.opname_history enable row level security;

create policy "allow_all_settings" on public.settings for all using (true) with check (true);
create policy "allow_all_families" on public.families for all using (true) with check (true);
create policy "allow_all_products" on public.products for all using (true) with check (true);
create policy "allow_all_transactions" on public.transactions for all using (true) with check (true);
create policy "allow_all_opname" on public.opname_history for all using (true) with check (true);

begin;
  create publication supabase_realtime for table
    public.settings,
    public.families,
    public.products,
    public.transactions,
    public.opname_history;
commit;
