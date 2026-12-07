-- شغّل الملف ده مرة واحدة في Supabase: SQL Editor
-- غيّر ADMIN_EMAIL لبريدك (3 أماكن)
create table hymns(
  id uuid primary key default gen_random_uuid(),
  name_ar text not null, name_cop text, occasion text,
  description text, reference text, audio_path text not null,
  created_at timestamptz default now());
create table saved(
  user_id uuid references auth.users on delete cascade,
  hymn_id uuid references hymns on delete cascade,
  primary key(user_id, hymn_id));
alter table hymns enable row level security;
alter table saved enable row level security;
create policy "everyone reads hymns" on hymns for select using (true);
create policy "admin manages hymns" on hymns for all
  using ((auth.jwt()->>'email')='ADMIN_EMAIL')
  with check ((auth.jwt()->>'email')='ADMIN_EMAIL');
create policy "users manage own saved" on saved for all
  using (auth.uid()=user_id) with check (auth.uid()=user_id);
insert into storage.buckets(id,name,public) values('hymns','hymns',true);
create policy "admin manages audio" on storage.objects for all
  using (bucket_id='hymns' and (auth.jwt()->>'email')='ADMIN_EMAIL')
  with check (bucket_id='hymns' and (auth.jwt()->>'email')='ADMIN_EMAIL');
