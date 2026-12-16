-- =========================================================
--  모두학교 크리스마스 사진 + 소원 보드 : Supabase 초기 설정
--  Supabase 대시보드 > SQL Editor 에 통째로 붙여넣고 [Run] 한 번!
-- =========================================================

-- 1) 소원 테이블
create table if not exists public.wishes (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text,
  wish        text not null check (char_length(wish) <= 80),
  photo_path  text not null,
  approved    boolean not null default false   -- 정보부 승인 후 true 로 바꾸면 갤러리에 표시
);

alter table public.wishes enable row level security;

-- 누구나(로그인 없이) 소원을 '등록'할 수 있음. 단, 처음엔 무조건 미승인 상태
drop policy if exists "wishes insert" on public.wishes;
create policy "wishes insert" on public.wishes
  for insert to anon
  with check (approved = false);

-- 갤러리 화면은 '승인된' 소원만 읽을 수 있음
drop policy if exists "wishes read approved" on public.wishes;
create policy "wishes read approved" on public.wishes
  for select to anon
  using (approved = true);

-- 2) 사진 보관함(버킷) : photos
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

-- 누구나 photos 보관함에 사진을 올릴 수 있음 (덮어쓰기·삭제는 불가)
drop policy if exists "photos upload" on storage.objects;
create policy "photos upload" on storage.objects
  for insert to anon
  with check (bucket_id = 'photos');


-- ---------------------------------------------------------
-- (선택) 승인 없이 올리자마자 바로 갤러리에 뜨게 하고 싶다면
-- 아래 두 줄의 맨 앞 '--' 를 지우고 한 번 더 Run 하세요.
-- ---------------------------------------------------------
-- alter table public.wishes alter column approved set default true;
-- drop policy "wishes insert" on public.wishes; create policy "wishes insert" on public.wishes for insert to anon with check (true);
