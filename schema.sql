-- ============================================================
-- Apna School by Ashu Bhaiya — Supabase Database Schema
-- FIXED 27 Nov 2026 — dobara run karne par bhi chalega.
-- Purani galti: CREATE POLICY me IF NOT EXISTS nahi hota, isliye
-- schema ko dusri baar run karne par ye error aata tha:
--   policy "public read classes" for table "classes" already exists
-- Fix: har CREATE POLICY se pehle DROP POLICY IF EXISTS lagaya gaya.
-- FIX v3 (27 Nov 2026, raat): ERROR 42P10 —
--   "there is no unique or exclusion constraint matching the
--   ON CONFLICT specification"
-- Wajah: tables pehle se bani hui thi BINA unique constraint ke
-- (jaise Table Editor se manual bani hon), to CREATE TABLE IF NOT
-- EXISTS ne unhe chhoda aur INSERT ... ON CONFLICT fail ho gaya,
-- kyunki ON CONFLICT ko us column par unique constraint chahiye.
-- Fix: saare ON CONFLICT inserts hata kar WHERE NOT EXISTS wale
-- safe inserts lagaye — ye purani tables par bhi chalte hain aur
-- dobara run karne par duplicate row bhi nahi banate. Tables
-- delete karne ki zaroorat NAHI hai.
-- FIX v4 (27 Nov 2026, raat): ERROR 42703 —
--   'column "id" referenced in foreign key constraint does not exist'
-- Wajah: dusre project me 'chapters' table pehle se bani thi, lekin
-- usme 'id' column HI NAHI tha (manual bani ya kisi aur app ki table).
-- CREATE TABLE IF NOT EXISTS ne use chhoda, aur 'topics' banate time
-- foreign key chapters(id) par fail ho gaya.
-- Fix: har table ke baad ADD COLUMN IF NOT EXISTS se missing columns
-- khud jod diye (self-healing), aur foreign key ko DO block me dala
-- taaki woh fail bhi ho to poora schema na ruke. Naye khaali project
-- me to ye pehle bhi Success hota tha — ab purani galat tables par
-- bhi Success hoga.
-- Scope: Sirf Maths, sirf Class 11 & 12 (Science stream).
-- ============================================================
-- Kaise use karein:
-- 1) Apna khud ka free Supabase project banao (supabase.com).
-- 2) Supabase Dashboard > SQL Editor kholo.
-- 3) Is poori file ko copy-paste karke "Run" dabao.
-- 4) Storage me do buckets banao: "pdfs" aur "images" (dono Public).
--    (Neeche SQL se bhi ban sakte hain.)
-- Note: Is file me koi key/password nahi hai. Keys apni khud ki
-- Project Settings > API se copy karke assets/pack/supabase-config.js
-- me dalo (guide: README-SUPABASE.md).
-- ============================================================

-- ---------- Classes ----------
create table if not exists public.classes (
  id bigint generated always as identity primary key,
  class_number int not null unique,
  created_at timestamptz not null default now()
);
-- Self-healing (42703 fix): table pehle se bani ho to missing columns jod do:
alter table public.classes add column if not exists id bigint generated always as identity;
alter table public.classes add column if not exists class_number int;
alter table public.classes add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.classes add constraint classes_pkey primary key (id);
exception when others then null;
end $$;
-- Safe seed (ON CONFLICT nahi — purani bina-unique tables par bhi chale):
insert into public.classes (class_number)
select v from (values (11),(12)) as t(v)
where not exists (select 1 from public.classes c where c.class_number = t.v);
-- Unique constraint ho to behtar hai; na ho to ye koshish chupchaap chhod deta hai:
do $$ begin
  create unique index if not exists classes_class_number_key on public.classes (class_number);
exception when others then null;
end $$;

-- ---------- Subjects ----------
create table if not exists public.subjects (
  id bigint generated always as identity primary key,
  name text not null unique,
  created_at timestamptz not null default now()
);
alter table public.subjects add column if not exists id bigint generated always as identity;
alter table public.subjects add column if not exists name text;
alter table public.subjects add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.subjects add constraint subjects_pkey primary key (id);
exception when others then null;
end $$;
insert into public.subjects (name)
select v from (values ('Maths')) as t(v)
where not exists (select 1 from public.subjects s where s.name = t.v);
do $$ begin
  create unique index if not exists subjects_name_key on public.subjects (name);
exception when others then null;
end $$;

-- ---------- Chapters ----------
create table if not exists public.chapters (
  id bigint generated always as identity primary key,
  class_number int not null,
  subject text not null,
  chapter_name text not null,
  created_at timestamptz not null default now()
);
alter table public.chapters add column if not exists id bigint generated always as identity;
alter table public.chapters add column if not exists class_number int;
alter table public.chapters add column if not exists subject text;
alter table public.chapters add column if not exists chapter_name text;
alter table public.chapters add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.chapters add constraint chapters_pkey primary key (id);
exception when others then null;
end $$;

-- ---------- Topics ----------
create table if not exists public.topics (
  id bigint generated always as identity primary key,
  chapter_id bigint,
  topic_name text not null,
  created_at timestamptz not null default now()
);
alter table public.topics add column if not exists id bigint generated always as identity;
alter table public.topics add column if not exists chapter_id bigint;
alter table public.topics add column if not exists topic_name text;
alter table public.topics add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.topics add constraint topics_pkey primary key (id);
exception when others then null;
end $$;
-- Foreign key DO block me: chapters(id) na mile ya type na mile to bhi schema na ruke:
do $$ begin
  alter table public.topics add constraint topics_chapter_id_fkey foreign key (chapter_id) references public.chapters(id) on delete cascade;
exception when others then null;
end $$;

-- ---------- PDFs ----------
create table if not exists public.pdfs (
  id bigint generated always as identity primary key,
  title text not null,
  slug text unique,
  class int not null,
  subject text not null,
  chapter text not null,
  topic text,
  description text,
  file_url text not null,
  file_size bigint default 0,
  downloads int not null default 0,
  youtube_link text,
  thumbnail_url text,
  is_today boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.pdfs add column if not exists id bigint generated always as identity;
alter table public.pdfs add column if not exists title text;
alter table public.pdfs add column if not exists slug text;
alter table public.pdfs add column if not exists class int;
alter table public.pdfs add column if not exists subject text;
alter table public.pdfs add column if not exists chapter text;
alter table public.pdfs add column if not exists topic text;
alter table public.pdfs add column if not exists description text;
alter table public.pdfs add column if not exists file_url text;
alter table public.pdfs add column if not exists file_size bigint default 0;
alter table public.pdfs add column if not exists downloads int not null default 0;
alter table public.pdfs add column if not exists youtube_link text;
alter table public.pdfs add column if not exists thumbnail_url text;
alter table public.pdfs add column if not exists is_today boolean not null default false;
alter table public.pdfs add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.pdfs add constraint pdfs_pkey primary key (id);
exception when others then null;
end $$;
create index if not exists pdfs_class_idx on public.pdfs (class);
create index if not exists pdfs_subject_idx on public.pdfs (subject);

-- Download count badhane ke liye helper function.
-- SECURITY DEFINER isliye: anon (student) RLS ke bawjood bhi sirf
-- downloads +1 kar sake, PDF row edit na kar sake.
create or replace function public.increment_downloads(pdf_id bigint)
returns void language sql security definer set search_path = public as $$
  update public.pdfs set downloads = downloads + 1 where id = pdf_id;
$$;

-- ---------- Notifications ----------
create table if not exists public.notifications (
  id bigint generated always as identity primary key,
  title text not null,
  text text not null,
  image_url text,
  link text,
  status text not null default 'published' check (status in ('published','scheduled')),
  publish_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);
alter table public.notifications add column if not exists id bigint generated always as identity;
alter table public.notifications add column if not exists title text;
alter table public.notifications add column if not exists text text;
alter table public.notifications add column if not exists image_url text;
alter table public.notifications add column if not exists link text;
alter table public.notifications add column if not exists status text not null default 'published';
alter table public.notifications add column if not exists publish_at timestamptz not null default now();
alter table public.notifications add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.notifications add constraint notifications_pkey primary key (id);
exception when others then null;
end $$;

-- ---------- Site Settings (ek hi row) ----------
create table if not exists public.site_settings (
  id int primary key default 1 check (id = 1),
  logo_url text,
  youtube_channel_url text default 'https://www.youtube.com/channel/UCWXPYeYUFm5UJ0ZNVw269Sg',
  telegram_url text,
  instagram_url text,
  facebook_url text,
  whatsapp_url text,
  contact_email text,
  hero_title text default 'Padhai, Ab Aasan Hai.',
  hero_sub text,
  google_verification text,
  bing_verification text,
  ga_id text,
  updated_at timestamptz not null default now()
);
alter table public.site_settings add column if not exists id int;
alter table public.site_settings add column if not exists logo_url text;
alter table public.site_settings add column if not exists youtube_channel_url text;
alter table public.site_settings add column if not exists telegram_url text;
alter table public.site_settings add column if not exists instagram_url text;
alter table public.site_settings add column if not exists facebook_url text;
alter table public.site_settings add column if not exists whatsapp_url text;
alter table public.site_settings add column if not exists contact_email text;
alter table public.site_settings add column if not exists hero_title text;
alter table public.site_settings add column if not exists hero_sub text;
alter table public.site_settings add column if not exists google_verification text;
alter table public.site_settings add column if not exists bing_verification text;
alter table public.site_settings add column if not exists ga_id text;
alter table public.site_settings add column if not exists updated_at timestamptz not null default now();
do $$ begin
  alter table public.site_settings add constraint site_settings_pkey primary key (id);
exception when others then null;
end $$;
insert into public.site_settings (id)
select 1 where not exists (select 1 from public.site_settings where id = 1);

-- ---------- Contact Messages ----------
create table if not exists public.contact_messages (
  id bigint generated always as identity primary key,
  name text not null,
  contact text not null,
  message text not null,
  created_at timestamptz not null default now()
);
alter table public.contact_messages add column if not exists id bigint generated always as identity;
alter table public.contact_messages add column if not exists name text;
alter table public.contact_messages add column if not exists contact text;
alter table public.contact_messages add column if not exists message text;
alter table public.contact_messages add column if not exists created_at timestamptz not null default now();
do $$ begin
  alter table public.contact_messages add constraint contact_messages_pkey primary key (id);
exception when others then null;
end $$;

-- ============================================================
-- Row Level Security (RLS)
-- Public ko sirf padhna (read) milega. Likhna sirf logged-in
-- admin (authenticated) karega. Admin user apne Supabase
-- Dashboard > Authentication > Users se KHUD banao.
-- ============================================================
alter table public.classes enable row level security;
alter table public.subjects enable row level security;
alter table public.chapters enable row level security;
alter table public.topics enable row level security;
alter table public.pdfs enable row level security;
alter table public.notifications enable row level security;
alter table public.site_settings enable row level security;
alter table public.contact_messages enable row level security;

drop policy if exists "public read classes" on public.classes;
create policy "public read classes" on public.classes for select using (true);
drop policy if exists "public read subjects" on public.subjects;
create policy "public read subjects" on public.subjects for select using (true);
drop policy if exists "public read chapters" on public.chapters;
create policy "public read chapters" on public.chapters for select using (true);
drop policy if exists "public read topics" on public.topics;
create policy "public read topics" on public.topics for select using (true);
drop policy if exists "public read pdfs" on public.pdfs;
create policy "public read pdfs" on public.pdfs for select using (true);
drop policy if exists "public read notifications" on public.notifications;
create policy "public read notifications" on public.notifications for select using (true);
drop policy if exists "public read settings" on public.site_settings;
create policy "public read settings" on public.site_settings for select using (true);

drop policy if exists "admin write classes" on public.classes;
create policy "admin write classes" on public.classes for all to authenticated using (true) with check (true);
drop policy if exists "admin write subjects" on public.subjects;
create policy "admin write subjects" on public.subjects for all to authenticated using (true) with check (true);
drop policy if exists "admin write chapters" on public.chapters;
create policy "admin write chapters" on public.chapters for all to authenticated using (true) with check (true);
drop policy if exists "admin write topics" on public.topics;
create policy "admin write topics" on public.topics for all to authenticated using (true) with check (true);
drop policy if exists "admin write pdfs" on public.pdfs;
create policy "admin write pdfs" on public.pdfs for all to authenticated using (true) with check (true);
drop policy if exists "admin write notifications" on public.notifications;
create policy "admin write notifications" on public.notifications for all to authenticated using (true) with check (true);
drop policy if exists "admin write settings" on public.site_settings;
create policy "admin write settings" on public.site_settings for all to authenticated using (true) with check (true);

drop policy if exists "anyone can send message" on public.contact_messages;
create policy "anyone can send message" on public.contact_messages for insert with check (true);
drop policy if exists "admin read messages" on public.contact_messages;
create policy "admin read messages" on public.contact_messages for select to authenticated using (true);
drop policy if exists "admin delete messages" on public.contact_messages;
create policy "admin delete messages" on public.contact_messages for delete to authenticated using (true);

-- ============================================================
-- Storage Buckets (PDF files aur images ke liye)
-- ============================================================
insert into storage.buckets (id, name, public)
select b.id, b.name, b.is_public from (values ('pdfs','pdfs',true),('images','images',true)) as b(id, name, is_public)
where not exists (select 1 from storage.buckets sb where sb.id = b.id);

drop policy if exists "public read pdf files" on storage.objects;
create policy "public read pdf files" on storage.objects for select
  using (bucket_id in ('pdfs','images'));
drop policy if exists "admin upload files" on storage.objects;
create policy "admin upload files" on storage.objects for insert to authenticated
  with check (bucket_id in ('pdfs','images'));
drop policy if exists "admin update files" on storage.objects;
create policy "admin update files" on storage.objects for update to authenticated
  using (bucket_id in ('pdfs','images'));
drop policy if exists "admin delete files" on storage.objects;
create policy "admin delete files" on storage.objects for delete to authenticated
  using (bucket_id in ('pdfs','images'));
