# Contributing to ARA 5259 — Curator · Rainwater Harvesting

Thanks for helping this circular agent grow.

- Keep the interface and docs trilingual (EN, PT-BR, ES); update all three when changing user-facing text.
- Keep it local-first: data stays in the browser; no servers, trackers or accounts.
- Keep the Crystal core in `src/` and specs in `spec/` aligned with the interface.
- Before opening a pull request, run:

```sh
crystal spec
node tests/run.mjs
```

- Describe the change and its reason in any of the three languages.
