# Ralist

A simple, country-based online radio website. It starts with Japan and Indonesia.

## Source of truth

The project's direction lives in `docs/`, not in agent memory. Read the relevant file before changing behavior:

- `docs/PRD.md`: vision, principles, scope per version
- `docs/FRD.md`: feature behavior
- `docs/NFRD.md`: quality targets
- `docs/TAD.md`: architecture and technical constraints
- `docs/DECISIONS.md`: decisions and their reasons
- `docs/REFERENCES.md`: data sources and licenses

Record new decisions from a conversation in `docs/DECISIONS.md` in the same change, and update the affected documents.

## Standing rules

- No telemetry, analytics, trackers, or accounts.
- Audio plays directly from the station, never through a Ralist server.
- The server accepts station IDs from the catalog, never URLs from users.
- Use a new data source only if its license is clear, and record it in `docs/REFERENCES.md`.
- `mise.toml` is an artifact. Do not delete or use it; the development environment is in `devenv.nix`.
- Everything in the repo is in US English: docs, code comments, commits, and issues. The only exception is the website's Indonesian text.
- Website text goes in the per-language text files, never directly in components. Every key exists in both English and Indonesian.

## Commands

Run these inside `devenv shell`. `web/` and `server/` are separate pnpm packages.

- `web/`: `pnpm dev`, `pnpm build`, `pnpm lint`
- `server/`: `pnpm dev`, `pnpm build`
