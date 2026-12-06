# Local development setup

**English** · [Español](local-setup.es.md)

## Prerequisites

- Node.js: use the version in [`.node-version`](../../.node-version).
- pnpm: use the `packageManager` version in [`package.json`](../../package.json).
- Docker with a running Linux container engine: required **only** for local Supabase. On Windows, Docker Desktop with the WSL 2 backend is the verified setup.

Run all commands from the repository root. For hosted delivery and recovery, see the [delivery runbook](delivery.md); local database resets do not affect the hosted database.

## Run the frontend

```sh
pnpm install --frozen-lockfile
pnpm dev
```

Open the local URL printed by Vite. The frontend does not require Docker, Supabase, or environment variables at this stage.

## Run checks and tests

```sh
pnpm format:check
pnpm lint
pnpm typecheck
pnpm build
pnpm test
pnpm exec playwright install chromium
pnpm test:e2e
```

Vitest checks theme preferences. Playwright starts its own local dev server and checks navigation and theme persistence in Chromium. Install Chromium before the first Playwright run and after a Playwright upgrade.

## Start local Supabase

Start Docker and run the following. Use the pinned CLI installed with the project; do not run `supabase login` or `supabase link` for local development.

```sh
docker info --format '{{.OSType}}'
pnpm exec supabase --version
pnpm exec supabase start
pnpm exec supabase status
```

Docker should report `linux`. The first Supabase start downloads container images and can take several minutes.

### Verify the technical migration

**Warning:** `db reset --local` deletes data in the local database and reapplies migrations. Run it only when you can discard that local data.

```sh
pnpm exec supabase db reset --local
pnpm exec supabase migration list --local
```

Check that `target.kind` is `local` and migration `20261128000000` is listed as applied. This migration only creates the `lion_foundation` schema; it adds no business tables or seed data.

When finished, stop the local stack:

```sh
pnpm exec supabase stop
```
