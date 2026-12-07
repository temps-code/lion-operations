<div align="center">

# LION Operations — Print Shop Management System

**A degree-project web system for print shop operations.**

![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-646CFF?style=for-the-badge&logo=vite&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-0F172A?style=for-the-badge&logo=tailwindcss&logoColor=38BDF8)
![Supabase Local](https://img.shields.io/badge/Supabase-Local-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)

![Stage: Foundation](https://img.shields.io/badge/Stage-Foundation-7C3AED?style=flat-square)
![Degree Project](https://img.shields.io/badge/Type-Degree_Project-475569?style=flat-square)

**English** · [Español](README.es.md)

[Live site](https://lion-operations.pages.dev/) · [Workflow](#business-workflow) · [Project status](#project-status) · [Quick start](#quick-start) · [Documentation](#documentation)

</div>

---

## Business workflow

**First planned workflow:** `Quote → Job`. This workflow is not implemented yet.

The planned scope covers customers, services, quotes, jobs, and payments. Commercial rollout and tax invoicing are out of scope.

## Project status

This repository is public to show the work from its foundation onward. The visible code, deployed technical foundation, and business functionality still being defined are distinct stages; publication does not imply a finished product.

| Status                         | What it means                                                                                                                                               |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Verified locally               | Frontend shell with navigation and themes, local Supabase with a technical migration, and automated tests. No business tables are included.                 |
| F0 technical foundation        | CI, previews and the first technical deployment have been exercised; the [live site](https://lion-operations.pages.dev/) is the navigation and theme shell. |
| Pending business functionality | Quote-to-job workflow, authentication and the interactive demo are not implemented.                                                                         |

## Stack

- **Frontend:** React, TypeScript, Vite, React Router, and Tailwind CSS.
- **Local backend:** Supabase and PostgreSQL via Docker. The frontend does not connect to Supabase yet.
- **Verification:** Vitest, Playwright, and a GitHub Actions workflow.

## Quick start

Use the Node.js version in [`.node-version`](.node-version) and the pnpm version in [`package.json`](package.json). Docker is not required to run the frontend.

```sh
pnpm install --frozen-lockfile
pnpm dev
```

Open the local URL printed by Vite.

## Documentation

- [Local development setup](docs/development/local-setup.md) — prerequisites, frontend checks, tests, and local Supabase.
- [Delivery runbook](docs/development/delivery.md) — deployment evidence, controls and recovery.
- [Contributing](CONTRIBUTING.md) — branches, commits, pull requests, and project tracking.
