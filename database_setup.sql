-- BRIGHT STARS SCHOOL database setup
-- Run in Supabase Dashboard -> SQL Editor.
-- Then enable Anonymous Sign-Ins:
-- Authentication -> Providers (or Sign In / Providers) -> Anonymous -> Enable.
-- Prototype warning: every visitor to the public website can create an anonymous
-- session and use the shared workspace. Do not use with sensitive real records
-- until role-based access and teacher identity verification are implemented.

create extension if not exists pgcrypto;

create table if not exists public.teacher_profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text,
 email text,
 signature text,
 created_at timestamptz default now()
);
create table if not exists public.school_profile (
 id uuid primary key default gen_random_uuid(),
 name text not null default 'BRIGHT STARS SCHOOL',
 address text, phone text, logo_url text,
 created_at timestamptz default now()
);
create table if not exists public.classes (
 id uuid primary key default gen_random_uuid(),
 name text not null unique, class_teacher text,
 created_at timestamptz default now()
);
create table if not exists public.subjects (
 id uuid primary key default gen_random_uuid(),
 name text not null unique, code text,
 created_at timestamptz default now()
);
create table if not exists public.academic_years (
 id uuid primary key default gen_random_uuid(),
 name text not null unique,
 status text not null default 'pending' check(status in ('active','pending','ended')),
 created_at timestamptz default now()
);
create table if not exists public.terms (
 id uuid primary key default gen_random_uuid(),
 academic_year_id uuid not null references public.academic_years(id) on delete cascade,
 name text not null check(name in ('Term 1','Term 2','Term 3')),
 status text not null default 'pending' check(status in ('active','pending','ended')),
 created_at timestamptz default now(),
 unique(academic_year_id,name)
);
create table if not exists public.students (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 class_id uuid not null references public.classes(id) on delete restrict,
 created_at timestamptz default now()
);
create table if not exists public.mark_batches (
 id uuid primary key default gen_random_uuid(),
 class_id uuid not null references public.classes(id) on delete restrict,
 academic_year_id uuid not null references public.academic_years(id) on delete restrict,
 term_id uuid not null references public.terms(id) on delete restrict,
 subject_id uuid not null references public.subjects(id) on delete restrict,
 marks_type text not null,
 submitted_by uuid references auth.users(id),
 status text not null default 'pending' check(status in ('pending','approved','rejected')),
 created_at timestamptz default now()
);
create table if not exists public.marks (
 id uuid primary key default gen_random_uuid(),
 batch_id uuid not null references public.mark_batches(id) on delete cascade,
 student_id uuid not null references public.students(id) on delete restrict,
 marks_obtained numeric(8,2) not null check(marks_obtained>=0),
 maximum_marks numeric(8,2) not null check(maximum_marks>0 and marks_obtained<=maximum_marks),
 created_at timestamptz default now()
);
create table if not exists public.conduct_marks (
 id uuid primary key default gen_random_uuid(),
 student_id uuid not null references public.students(id) on delete cascade,
 academic_year_id uuid not null references public.academic_years(id) on delete cascade,
 term_name text not null check(term_name in ('Term 1','Term 2','Term 3')),
 marks numeric(5,2) not null check(marks>=0 and marks<=100),
 comment text,
 unique(student_id,academic_year_id,term_name)
);

do $$
declare t text;
begin
 foreach t in array array['teacher_profiles','school_profile','classes','subjects','academic_years','terms','students','mark_batches','marks','conduct_marks']
 loop
  execute format('alter table public.%I enable row level security',t);
  execute format('drop policy if exists "Prototype authenticated access" on public.%I',t);
  execute format('create policy "Prototype authenticated access" on public.%I for all to authenticated using (true) with check (true)',t);
 end loop;
end $$;

create or replace function public.create_teacher_profile()
returns trigger language plpgsql security definer set search_path=public
as $$
begin
 insert into public.teacher_profiles(id,email) values(new.id,new.email)
 on conflict(id) do update set email=excluded.email;
 return new;
end;
$$;
drop trigger if exists on_auth_user_created_teacher_profile on auth.users;
create trigger on_auth_user_created_teacher_profile
after insert on auth.users for each row execute procedure public.create_teacher_profile();

insert into public.school_profile(name)
select 'BRIGHT STARS SCHOOL'
where not exists(select 1 from public.school_profile);
