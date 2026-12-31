# Ralist

A simple, (for now only country-based) online radio website. It would starts with just Japan and Indonesia, but may include other countries; the project started with those two because they are frequented by project owner

## Source of truth

The project's direction lives in `docs/`, not in agent memory, so any changes to project direction must be placed inside it not just in agent's memory. Read the relevant file before changing behavior (the list may increased and more files in docs/ may appears as development moved):

- `docs/PRD.md`: vision, principles, scope per version
- `docs/FRD.md`: feature behavior
- `docs/NFRD.md`: quality targets
- `docs/TAD.md`: architecture and technical constraints
- `docs/DECISIONS.md`: decisions and their reasons
- `docs/REFERENCES.md`: data sources and licenses
- `docs/plans/`: one implementation plan per version, split into tasks

Record new decisions from a conversation in `docs/DECISIONS.md` in the same change, and update the affected documents.

## Standing rules

- No telemetry, analytics, trackers, cookies, or accounts, including for performance or bug tracking. The platform/website should be free and open source minded.
- Before storing anything new in the browser, update the storage notice (FR-15 in `docs/FRD.md`).
- Audio plays directly from the station, never through a Ralist server, though the audio route needs to be good enough that Ralist's server wouldn't be the bottleneck.
- The server accepts station IDs from the catalog, never URLs from users.
- Use a new data source only if its license is clear, and record it in `docs/REFERENCES.md`.
- `mise.toml` is an artifact. Do not delete or use it; the development environment is in `devenv.nix`.
- Everything in the repo is in US English: docs, code comments, commits, and issues. The only exception is the website's Indonesian text.
- Format every file with Prettier (default configuration) before committing it, except lock files.
- Use native links, buttons, and form controls so Vimium and Vimium C work. Do not add single-key shortcuts.
- Treat imported like files and catalog data as untrusted input.
- Website text goes in the per-language text files, never directly in components. Every key exists in both English and Indonesian.

## Workflow

- Work on one task from the current plan in `docs/plans/` per session, and tick it in the same commit.
- Planning and reviews use Opus. Implementation uses Sonnet.
- Reviews happen in a new session: once per version, plus the extra checkpoint in the 0.1 plan.

## Commands

Run these inside `devenv shell`. `web/` and `server/` are separate pnpm packages.

- Formatting: `prettier --write <files>`. A git hook from `devenv.nix` also does this on commit; if it changes a file, stage it and commit again
- `web/`: `pnpm dev`, `pnpm build`, `pnpm lint`
- `server/`: `pnpm dev`, `pnpm build`
