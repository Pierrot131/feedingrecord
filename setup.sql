-- =====================================================
-- わんこごはん日誌 - Supabase セットアップSQL
-- Supabase ダッシュボード > SQL Editor に貼り付けて実行
-- =====================================================

-- テーブル作成
create table if not exists foods (
  id text primary key,
  name text not null,
  protein numeric default 0,
  calories numeric default 0,
  maker text default '',
  memo text default '',
  created_at timestamptz default now()
);

create table if not exists records (
  id text primary key,
  date text not null,
  meal_time text not null,
  food_id text,
  amount numeric,
  updated_at timestamptz default now(),
  unique (date, meal_time)
);

create table if not exists weights (
  id text primary key,
  date text not null unique,
  weight numeric not null,
  updated_at timestamptz default now()
);

create table if not exists settings (
  key text primary key,
  value text not null
);

create table if not exists poops (
  id text primary key,
  date text not null unique,
  status text not null,
  updated_at timestamptz default now()
);

-- デフォルト設定
insert into settings (key, value)
  values ('targetProtein', '50')
  on conflict (key) do nothing;

-- Row Level Security（有効化 + 全員アクセス許可）
alter table foods    enable row level security;
alter table records  enable row level security;
alter table weights  enable row level security;
alter table settings enable row level security;
alter table poops    enable row level security;

drop policy if exists "allow_all" on foods;
drop policy if exists "allow_all" on records;
drop policy if exists "allow_all" on weights;
drop policy if exists "allow_all" on settings;
drop policy if exists "allow_all" on poops;

create policy "allow_all" on foods    for all using (true) with check (true);
create policy "allow_all" on records  for all using (true) with check (true);
create policy "allow_all" on weights  for all using (true) with check (true);
create policy "allow_all" on settings for all using (true) with check (true);
create policy "allow_all" on poops    for all using (true) with check (true);
