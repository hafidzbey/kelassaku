-- 0001_init.sql — skema awal KelasSaku (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.lesson_packs (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  title text not null, grade text, storage_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists lesson_packs_owner_idx
  on public.lesson_packs (owner_id, created_at desc);

create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  lesson_pack_id uuid references public.lesson_packs(id) on delete set null, score int, total int, completed_offline boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists quiz_attempts_owner_idx
  on public.quiz_attempts (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.lesson_packs enable row level security;

create policy "lesson_packs owner select" on public.lesson_packs
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "lesson_packs owner insert" on public.lesson_packs
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "lesson_packs owner update" on public.lesson_packs
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "lesson_packs owner delete" on public.lesson_packs
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.quiz_attempts enable row level security;

create policy "quiz_attempts owner select" on public.quiz_attempts
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_attempts owner insert" on public.quiz_attempts
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_attempts owner update" on public.quiz_attempts
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_attempts owner delete" on public.quiz_attempts
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
