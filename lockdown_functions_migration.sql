-- Lock down database functions flagged by the Supabase security advisor.
--
-- 1. Trigger functions are run by the database when a row changes. Nobody needs
--    to call them through the public API (/rest/v1/rpc/...), so take EXECUTE
--    away from the public API roles. The triggers keep working: Postgres only
--    checks EXECUTE when a trigger is created, not each time it fires.
revoke execute on function public.challenges_restrict_update()   from public, anon, authenticated;
revoke execute on function public.enforce_minor_chat_members()   from public, anon, authenticated;
revoke execute on function public.enforce_minor_chat_messages()  from public, anon, authenticated;
revoke execute on function public.notify_admins_of_report()      from public, anon, authenticated;
revoke execute on function public.trigger_send_push()            from public, anon, authenticated;
revoke execute on function public.reject_objectionable_message() from public, anon, authenticated;

-- 2. Functions the app calls while signed in: signed-out visitors don't need them.
revoke execute on function public.upsert_story_progress(integer, integer, integer, boolean) from public, anon;
revoke execute on function public.save_apple_refresh_token(text) from public, anon;
revoke execute on function public.search_players(text)           from public, anon;

-- 3. Pin the search path so a function can't be tricked into using look-alike objects.
alter function public.minor_display_name(uuid)                    set search_path = public;
alter function public.trigger_send_push()                         set search_path = public;
alter function public.reject_objectionable_message()              set search_path = public;
alter function public.upsert_story_progress(integer, integer, integer, boolean) set search_path = public;
