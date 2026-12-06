# Foundation delivery

The workflow in [Foundation CI](../../.github/workflows/ci.yml) verifies pull requests and pushes to `main`. Remote publication is disabled until the corresponding repository variable is set to `true`.

## Configure the destinations

1. Create a Cloudflare Pages **Direct Upload** project with `main` as the production branch. This plan uses one project for previews and the production frontend.
2. Confirm the intended hosted Supabase **demo** database and its connection details. The GitHub runner must be able to reach it; use the session pooler connection when the direct endpoint is not reachable. Never use a real customer database.
3. Add the following repository variables and secrets in GitHub. Do not print secret values or commit them.

| Name                       | Kind     | Purpose                                              |
| -------------------------- | -------- | ---------------------------------------------------- |
| `CLOUDFLARE_ACCOUNT_ID`    | Variable | Account that owns the Pages project                  |
| `CLOUDFLARE_PAGES_PROJECT` | Variable | Direct Upload project name                           |
| `CLOUDFLARE_PAGES_TOKEN`   | Secret   | Pages edit access on the designated account          |
| `SUPABASE_DEMO_DB_URL`     | Secret   | Connection URL for the hosted demo database          |
| `PAGES_PREVIEWS_ENABLED`   | Variable | Enable trusted PR previews and status comments       |
| `MAIN_DEPLOY_ENABLED`      | Variable | Enable hosted migrations and publication from `main` |

The Pages credential can publish to the shared destination; separate jobs are not an isolation boundary. Only trusted collaborators should be able to push branches to this repository. Previews can be public even though the repository is private. Do not include credentials, real data, or restricted assets in the build.

## Validate in order

1. With publishing disabled, verify both CI jobs on the integration PR. Keep `MAIN_DEPLOY_ENABLED` disabled until the real destination has been reviewed.
2. Enable previews and run the workflow on a trusted same-repository PR. Confirm that the `pr-<number>` URL serves the verified revision, the single PR comment identifies the head and tested merge commit, and the frontend makes no requests to the hosted Supabase service. Forks and Dependabot PRs do not publish.
3. Demonstrate failure handling on an approved test PR: a failed check must not publish a new preview, and the comment must not present any previous build as current. Test the hosted publication gate without granting access to the demo database, not by sending deliberately broken migrations to it.
4. When authorized, enable main publication and trigger a push to `main` through an approved merge. Verify both checks, the hosted demo migration, the Pages upload, and the public URL with the expected build SHA. Record the PR, Actions run, preview, and deployment links in the F0 evidence.

Before hosted migration and again before production publication, the workflow checks that its tested revision is still the head of `main`. An unavailable API, invalid response, or stale revision stops that operation. These checks are not atomic with migration or publication: `main` can advance after a check, so serialization and operator monitoring remain important.

## Recovery

Disable the appropriate publishing variable to stop future runs; cancel a run that is already active if needed. For frontend recovery, identify the last known-good production deployment in Pages and roll back to it, then verify the URL and build SHA. For a database migration failure, inspect the log and migration history before retrying; take a backup or export as appropriate before making any manual changes. A frontend rollback does not undo database migrations.
