-- Ejecutar UNA vez en Supabase > SQL Editor, DESPUÉS de crear los dos usuarios
create table profiles(id uuid primary key references auth.users on delete cascade, role text unique not null check(role in('april','jenn')));
insert into profiles select id,split_part(email,'@',1) from auth.users where email in('april@example.com','jenn@example.com');
create function member() returns boolean language sql security definer set search_path=public as $$select exists(select 1 from profiles where id=auth.uid())$$;
create table progress(id int primary key, data jsonb not null default '{}', version int not null default 0);
insert into progress(id) values(1);
create table messages(id bigint generated always as identity primary key, sender uuid not null default auth.uid() references profiles, body text not null check(char_length(body) between 1 and 500), created_at timestamptz not null default now(), read_at timestamptz);
create table letter(id int primary key default 1, body text not null);
alter table profiles enable row level security; alter table progress enable row level security;
alter table messages enable row level security; alter table letter enable row level security;
create policy p1 on profiles for select using(member());
create policy p2 on progress for select using(member());
create policy p3 on messages for select using(member());
create policy p4 on letter for select using(member());
revoke insert,update,delete on profiles,progress,messages,letter from anon,authenticated;
grant insert(body) on messages to authenticated;
create policy p5 on messages for insert with check(member() and sender=auth.uid());
create function save_progress(d jsonb, v int) returns int language sql security definer set search_path=public as $$update progress set data=d,version=version+1 where id=1 and version=v and member() returning version$$;
create function mark_read() returns void language sql security definer set search_path=public as $$update messages set read_at=now() where read_at is null and sender<>auth.uid() and member()$$;
create function set_jenn_code(code text) returns void language plpgsql security definer set search_path=public,extensions as $$
declare j uuid; begin
 if not exists(select 1 from profiles where id=auth.uid() and role='april') then raise exception 'no autorizado'; end if;
 if char_length(code)<8 then raise exception 'muy corto'; end if;
 select id into j from profiles where role='jenn';
 update auth.users set encrypted_password=crypt(code,gen_salt('bf')) where id=j;
 delete from auth.sessions where user_id=j;
end$$;
