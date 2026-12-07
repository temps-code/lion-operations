# Foundation delivery

**English** · [Español](delivery.es.md)

The workflow in [Foundation CI](../../.github/workflows/ci.yml) verifies pull requests and pushes to `main`. Publication is controlled by repository variables; their current values must be checked by an authorized operator. The deployed technical shell is at https://lion-operations.pages.dev/. It is not an interactive business demo.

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

The Pages credential can publish to the shared destination; separate jobs are not an isolation boundary. Only trusted collaborators should be able to push branches to this repository. Previews can be public. Do not include credentials, real data, or restricted assets in the build.

By design, CI for a PR from a fork runs without deployment secrets and does not publish a preview. This fork path has not been validated end to end. GitHub may require approval before running workflows from a fork, depending on repository policy; check the actual policy rather than assuming a configuration. A merge to `main` triggers the CD workflow, subject to its publication controls.

## Recorded evidence

- PRs #2, #3 and #4 provide integration and preview evidence; the publication-gate dry run is run `47578649267`.
- The first main deployment followed PR #5 at SHA `c20201c`: run `47587637683`. It applied technical migration `20261128000000` and published the frontend.
- These records do not establish that guard tests run in CI. Consult each run for its actual checks and outcome.

## Validate in order

1. With publishing disabled, verify both CI jobs on the integration PR. Keep `MAIN_DEPLOY_ENABLED` disabled until the real destination has been reviewed.
2. Enable previews and run the workflow on a trusted same-repository PR. Confirm that the `pr-<number>` URL serves the verified revision, the single PR comment identifies the head and tested merge commit, and the frontend makes no requests to the hosted Supabase service. Forks and Dependabot PRs do not publish.
3. Demonstrate failure handling on an approved test PR: a failed check must not publish a new preview, and the comment must not present any previous build as current. Test the hosted publication gate without granting access to the demo database, not by sending deliberately broken migrations to it.
4. When authorized, enable main publication and trigger a push to `main` through an approved merge. Verify both checks, the hosted demo migration, the Pages upload, and the public URL with the expected build SHA. Record the PR, Actions run, preview, and deployment links in the F0 evidence.

Before hosted migration and again before production publication, the workflow checks that its tested revision is still the head of `main`. An unavailable API, invalid response, or stale revision stops that operation. These checks are not atomic with migration or publication: `main` can advance after a check, so serialization and operator monitoring remain important.

On enabled main pushes, the workflow compares the exact run SHA with the SHA served by `https://lion-operations.pages.dev/build-sha.txt`. A net diff limited to `docs/`, root README or CONTRIBUTING Markdown files, and PR or issue templates skips hosted migration and publication; CI still runs. Unknown or unverifiable bases and other changes retain the full pipeline. The job summary records the decision. PR checks remain unchanged. Trusted PR previews skip publication when the tested merge commit's first parent matches the event base and the net changes are documentation-only under the same classifier rules. The comment reports this intentional skip and warns that an earlier preview may be stale. Missing or unverifiable evidence retains preview publication.

## Verify a documentation-only skip

- On a trusted same-repository PR containing only the documentation change, confirm all required checks pass and the PR comment reports the intentional preview skip and warns that an earlier preview may be stale.
- Before merging, record the SHA served by `https://lion-operations.pages.dev/build-sha.txt`. After the same change reaches `main` with publication enabled, inspect the run summary and confirm hosted migration and deployment were skipped, then confirm the served SHA is unchanged. Record links and observed results as evidence.

## Recovery

Disable the appropriate publishing variable to stop future runs; cancel a run that is already active if needed. For frontend recovery, identify the last known-good production deployment in Pages and roll back to it, then verify the URL and build SHA. A frontend rollback does not undo database migrations.

If migration succeeded but publication did not, do not assume the database was rolled back or blindly rerun the entire release. Inspect the run, hosted migration history, current `main` head and Pages deployment; confirm which revision and schema are actually active. Keep the served frontend compatible with the applied schema, resolve the cause, and only retry publication through an authorized, current verified run. If compatibility is broken, coordinate database recovery separately using an appropriate backup or a reviewed forward migration; do not manually alter migration history without investigation. For a migration failure, inspect logs and history before retrying, and take a backup or export as appropriate before manual changes.

Design subsequent schema changes for compatibility with both the currently served frontend and the incoming revision during the migration-to-publication window. The head checks are not atomic, so an operator must monitor concurrent changes.
