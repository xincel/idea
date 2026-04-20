# Supabase incremental SQL

For **new** projects you can still run the full script: `store/supabase_schema.sql`.

For **existing** databases that were already provisioned from an older `supabase_schema.sql`, prefer applying only the snippets here (in order by filename date), then recording what ran in your own migration log.

| File | Purpose |
|------|---------|
| `20260411_accept_trip_invite.sql` | RPC `accept_trip_invite` + `grant execute` (invite join bypasses `trip_invites` RLS) |
| `20260412_display_names_for_trip_mates.sql` | RPC `display_names_for_trip_mates` — read `profiles.display_name` for co-trip members |

Re-running `create or replace function` is idempotent. Review each file before executing on production.

**Client-side schema** (SQLite / Drift) lives under `lib/data/drift/` with numbered `migration` steps — keep server migration filenames and client migration order mentally aligned when you change columns or RPC contracts, even though the two stores are separate.
