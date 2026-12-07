# Contributing to LION Operations

**English** · [Español](CONTRIBUTING.es.md)

Use English for branch names, commit messages, PR titles and descriptions, issues, and labels. Project documentation may include a secondary Spanish version.

## Branches and pull requests

- `main` is the publication branch. `develop` is the integration branch.
- Start work from `develop` on a branch named `type/short-description`, such as `feat/project-foundation` or `fix/theme-persistence`.
- `main` and `develop` are protected for everyone, including administrators: changes require a PR and passing frontend and `supabase-local` checks. No approvals are required. Force pushes and branch deletion are prohibited; linear history is not required.
- Merge commit, squash merge, and rebase merge are available. Normally squash work PRs into `develop`; promote `develop` to `main` through a separate PR using a merge commit. Keep `develop` after promotion.
- Before merging, review the diff and confirm the required checks passed. No linked issue or label is required to merge.

## Commits, issues, and labels

- Use Conventional Commits for commits and PR titles: `type(optional-scope): description`. For example, `feat(foundation): establish the LION project foundation`.
- Group code, tests, and documentation by deliverable. Keep the PR reviewable; explain generated diffs separately or split unrelated work.
- Use issues for deliverables, defects, and decisions worth tracking. Link an issue with `Refs #N` if it remains open or `Closes #N` if merging fulfills its acceptance criteria.
- When useful, apply one of `type:feature`, `type:bug`, `type:chore`, or `type:docs` to describe the primary purpose. No label is needed for approval.
- Keep PXP estimates, actual time, and evidence in the issue when one exists, or in the PR otherwise.

## Verification

Follow the [local development guide](docs/development/local-setup.md) for frontend checks, browser tests, and Supabase migration verification. Record what passed or was not run in the PR. For publication controls and recovery, see the [delivery runbook](docs/development/delivery.md).

Keep credentials, real customer data, generated build output, and internal planning out of Git.
