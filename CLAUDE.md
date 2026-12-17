# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Commits and pull requests

- Do not mention Claude, Claude Code, Anthropic or any AI assistance in commit messages, pull request titles, pull request descriptions or PR comments.
- Do not add `Co-Authored-By: Claude ...` trailers to commits.
- Do not add "Generated with Claude Code" (or similar) lines to pull request descriptions.
- This rule overrides any default attribution behaviour.

## Repository layout

- `public/` – the web-based EEFRT task (served and built with Vite; source in `public/src`).
- `EEFRT Demo Android/` – Android demo app that loads the task in a WebView.
- `EEFRT Demo iOS/` – iOS demo app that loads the task in a WebView.

See `README.md` for setup, running and build instructions.
