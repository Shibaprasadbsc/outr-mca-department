-- Ensures every newly registered Supabase Auth user gets a matching public profile.
-- Safe to run in the Supabase SQL Editor after the public.profiles table exists.
-- It replaces the function used by the existing on_auth_user_created trigger.

create or replace function public.create_user_profile()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    new.email
  )
  on conflict (id) do update
    set full_name = excluded.full_name,
        email = excluded.email;

  return new;
end;
$$;
