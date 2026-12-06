-- Phase 1 database foundation for Supabase PostgreSQL.
-- RLS is enabled; no public policies are created until the auth model is defined.

create extension if not exists pgcrypto;

create table if not exists public.source_websites (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  base_url text not null unique,
  adapter_key text not null,
  is_enabled boolean not null default false,
  crawl_interval_minutes integer not null default 360 check (crawl_interval_minutes >= 60),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.scrape_jobs (
  id uuid primary key default gen_random_uuid(),
  source_website_id uuid references public.source_websites(id) on delete set null,
  job_type text not null check (job_type in ('products', 'media_metadata')),
  status text not null default 'queued' check (status in ('queued', 'running', 'succeeded', 'failed', 'cancelled')),
  started_at timestamptz,
  finished_at timestamptz,
  error_message text,
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  source_website_id uuid references public.source_websites(id) on delete set null,
  source_product_id text,
  product_url text not null,
  title text not null,
  description text,
  currency_code char(3),
  current_price numeric(14,2),
  original_price numeric(14,2),
  availability text,
  image_url text,
  content_hash text,
  first_seen_at timestamptz not null default now(),
  last_seen_at timestamptz not null default now(),
  unique (source_website_id, product_url)
);

create table if not exists public.product_price_history (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  price numeric(14,2) not null,
  currency_code char(3) not null,
  recorded_at timestamptz not null default now()
);

create table if not exists public.media_assets (
  id uuid primary key default gen_random_uuid(),
  source_website_id uuid references public.source_websites(id) on delete set null,
  source_url text not null unique,
  media_type text not null check (media_type in ('image', 'video')),
  title text,
  description text,
  thumbnail_url text,
  mime_type text,
  file_size_bytes bigint check (file_size_bytes is null or file_size_bytes >= 0),
  duration_seconds numeric(10,2),
  storage_key text,
  rights_status text not null default 'unverified' check (rights_status in ('unverified', 'permitted', 'restricted', 'rejected')),
  created_at timestamptz not null default now()
);

create table if not exists public.content_items (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references public.products(id) on delete set null,
  media_asset_id uuid references public.media_assets(id) on delete set null,
  content_type text not null check (content_type in ('product', 'image', 'video', 'article')),
  caption text,
  approval_status text not null default 'pending' check (approval_status in ('pending', 'approved', 'rejected')),
  publishing_mode text not null default 'approval' check (publishing_mode in ('approval', 'automatic')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.telegram_destinations (
  id uuid primary key default gen_random_uuid(),
  display_name text not null,
  chat_id text not null unique,
  destination_type text not null check (destination_type in ('channel', 'group')),
  is_enabled boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.publishing_jobs (
  id uuid primary key default gen_random_uuid(),
  content_item_id uuid not null references public.content_items(id) on delete cascade,
  destination_id uuid not null references public.telegram_destinations(id) on delete cascade,
  status text not null default 'queued' check (status in ('queued', 'scheduled', 'sending', 'sent', 'failed', 'cancelled')),
  scheduled_at timestamptz,
  telegram_message_id text,
  attempt_count integer not null default 0 check (attempt_count >= 0),
  last_error text,
  created_at timestamptz not null default now(),
  unique (content_item_id, destination_id)
);

create index if not exists idx_scrape_jobs_status_created on public.scrape_jobs(status, created_at desc);
create index if not exists idx_products_last_seen on public.products(last_seen_at desc);
create index if not exists idx_price_history_product_recorded on public.product_price_history(product_id, recorded_at desc);
create index if not exists idx_content_items_approval on public.content_items(approval_status, created_at desc);
create index if not exists idx_publishing_jobs_status_schedule on public.publishing_jobs(status, scheduled_at);

alter table public.source_websites enable row level security;
alter table public.scrape_jobs enable row level security;
alter table public.products enable row level security;
alter table public.product_price_history enable row level security;
alter table public.media_assets enable row level security;
alter table public.content_items enable row level security;
alter table public.telegram_destinations enable row level security;
alter table public.publishing_jobs enable row level security;

-- No anon/authenticated policies yet: access is denied until role policies are designed.
