-- Lock orders and product_weights to the logged-in site admin only.
-- Undoes the anonymous access from 011_restore_oct28_anonymous_access.sql.
-- The site now logs in via Supabase Auth (user anwar), and the existing
-- *_owner_only policies allow users listed in app_private.site_admin_users.

begin;

drop policy if exists orders_public_anon_access on public.orders;
revoke select, insert, update, delete on table public.orders from anon;

drop policy if exists product_weights_public_anon_access on public.product_weights;
revoke select, insert, update, delete on table public.product_weights from anon;

commit;
