-- ============================================================
-- Apna School by Ashish Bhaiya — Supabase Database Schema
-- Scope: Sirf Maths, sirf Class 11 & 12 (Science stream) — Ashish Bhaiya sirf yahi padhate hain.
-- ============================================================
-- Kaise use karein:
-- 1) Apna khud ka free Supabase project banao (supabase.com) — apne account se.
-- 2) Supabase Dashboard > SQL Editor kholo.
-- 3) Is poori file ko copy-paste karke "Run" dabao.
-- 4) Storage me do buckets banao: "pdfs" aur "images" (dono Public).
--    (Neeche SQL se bhi ban sakte hain.)
-- Note: Is file me koi key/password nahi hai. Keys hamesha apni khud ki
-- Project Settings > API se copy karke Vercel Environment Variables me dalo.
-- ============================================================

-- ---------- Classes ----------
create table if not exists public.classes (
  id bigint generated always as identity primary key,
  class_number int not null unique,
  created_at timestamptz not null default now()
);
insert into public.classes (class_number) values (11),(12)
on conflict (class_number) do nothing;

-- ---------- Subjects ----------
create table if not exists public.subjects (
  id bigint generated always as identity primary key,
  name text not null unique,
  created_at timestamptz not null default now()
);
insert into public.subjects (name) values
  ('Maths')
on conflict (name) do nothing;

-- ---------- Chapters ----------
create table if not exists public.chapters (
  id bigint generated always as identity primary key,
  class_number int not null,
  subject text not null,
  chapter_name text not null,
  created_at timestamptz not null default now()
);

-- ---------- Topics ----------
create table if not exists public.topics (
  id bigint generated always as identity primary key,
  chapter_id bigint references public.chapters(id) on delete cascade,
  topic_name text not null,
  created_at timestamptz not null default now()
);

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
  file_url text not null,          -- Supabase Storage "pdfs" bucket ki public URL
  file_size bigint default 0,      -- bytes me
  downloads int not null default 0,
  youtube_link text,
  thumbnail_url text,              -- Supabase Storage "images" bucket ki URL
  is_today boolean not null default false,  -- true ho to Home ke 'Aaj Padhaya Gaya Notes / Today's Material' section me dikhega
  created_at timestamptz not null default now()
);
create index if not exists pdfs_class_idx on public.pdfs (class);
create index if not exists pdfs_subject_idx on public.pdfs (subject);

-- Download count badhane ke liye helper function
create or replace function public.increment_downloads(pdf_id bigint)
returns void language sql as $$
  update public.pdfs set downloads = downloads + 1 where id = pdf_id;
$$;

-- ---------- Notifications ----------
create table if not exists public.notifications (
  id bigint generated always as identity primary key,
  title text not null,
  text text not null,
  image_url text,                  -- "images" bucket ki URL (optional)
  link text,                       -- PDF ya video link (optional)
  status text not null default 'published' check (status in ('published','scheduled')),
  publish_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

-- ---------- Site Settings (ek hi row) ----------
create table if not exists public.site_settings (
  id int primary key default 1 check (id = 1),
  logo_url text,
  youtube_channel_url text default 'https://www.youtube.com/channel/UCWXPYeYUFm5UJ0ZNVw269Sg',
  telegram_url text,
  contact_email text,
  hero_title text default 'Padhai, Ab Aasan Hai.',
  hero_sub text,
  google_verification text,
  bing_verification text,
  ga_id text,
  updated_at timestamptz not null default now()
);
insert into public.site_settings (id) values (1) on conflict (id) do nothing;

-- ---------- Contact Messages ----------
create table if not exists public.contact_messages (
  id bigint generated always as identity primary key,
  name text not null,
  contact text not null,           -- mobile number ya email
  message text not null,
  created_at timestamptz not null default now()
);

-- ============================================================
-- Row Level Security (RLS)
-- Public ko sirf padhna (read) milega. Likhna (insert/update/delete)
-- sirf logged-in admin (authenticated) karega.
-- Admin user apne Supabase Dashboard > Authentication > Users se
-- KHUD banao — apna email + apna password. Yahan koi password nahi hai.
-- ============================================================
alter table public.classes enable row level security;
alter table public.subjects enable row level security;
alter table public.chapters enable row level security;
alter table public.topics enable row level security;
alter table public.pdfs enable row level security;
alter table public.notifications enable row level security;
alter table public.site_settings enable row level security;
alter table public.contact_messages enable row level security;

create policy "public read classes" on public.classes for select using (true);
create policy "public read subjects" on public.subjects for select using (true);
create policy "public read chapters" on public.chapters for select using (true);
create policy "public read topics" on public.topics for select using (true);
create policy "public read pdfs" on public.pdfs for select using (true);
create policy "public read notifications" on public.notifications for select using (true);
create policy "public read settings" on public.site_settings for select using (true);

create policy "admin write classes" on public.classes for all to authenticated using (true) with check (true);
create policy "admin write subjects" on public.subjects for all to authenticated using (true) with check (true);
create policy "admin write chapters" on public.chapters for all to authenticated using (true) with check (true);
create policy "admin write topics" on public.topics for all to authenticated using (true) with check (true);
create policy "admin write pdfs" on public.pdfs for all to authenticated using (true) with check (true);
create policy "admin write notifications" on public.notifications for all to authenticated using (true) with check (true);
create policy "admin write settings" on public.site_settings for all to authenticated using (true) with check (true);

-- Koi bhi visitor contact form bhej sakta hai, padhna sirf admin ka kaam hai
create policy "anyone can send message" on public.contact_messages for insert with check (true);
create policy "admin read messages" on public.contact_messages for select to authenticated using (true);
create policy "admin delete messages" on public.contact_messages for delete to authenticated using (true);

-- ============================================================
-- Storage Buckets (PDF files aur images ke liye)
-- Dashboard > Storage se bhi bana sakte ho — dono buckets ko PUBLIC rakho.
-- ============================================================
insert into storage.buckets (id, name, public) values ('pdfs', 'pdfs', true)
on conflict (id) do nothing;
insert into storage.buckets (id, name, public) values ('images', 'images', true)
on conflict (id) do nothing;

create policy "public read pdf files" on storage.objects for select
  using (bucket_id in ('pdfs','images'));
create policy "admin upload files" on storage.objects for insert to authenticated
  with check (bucket_id in ('pdfs','images'));
create policy "admin update files" on storage.objects for update to authenticated
  using (bucket_id in ('pdfs','images'));
create policy "admin delete files" on storage.objects for delete to authenticated
  using (bucket_id in ('pdfs','images'));
