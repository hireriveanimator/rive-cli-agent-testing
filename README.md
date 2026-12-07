# Rive CLI: agent workflow, headless tests and CI

Ready-to-use scripts and a GitHub Actions workflow for the **Rive CLI**. Use them to let a coding agent (Claude Code, Cursor, Codex) build a Rive scene, check it with headless screenshots and data, and run the checks on every pull request.

This repo goes with my article **[Rive CLI with Claude Code and Cursor: Build, Test and Ship Rive Animations from the Terminal](https://dev.to/hireriveanimator/rive-cli-with-claude-code-and-cursor-build-test-and-ship-rive-animations-from-the-terminal-9hn)** on dev.to, which explains each step in detail.

## What's inside

| File | What it does |
|---|---|
| [`scripts/rive-check.sh`](scripts/rive-check.sh) | Verifies the build, runs Luau tests and captures screenshots at two viewport sizes |
| [`scripts/toggle-test.sh`](scripts/toggle-test.sh) | Proves a toggle works with `--compare`: rest, one click, two clicks |
| [`examples/rive-ci.yml`](examples/rive-ci.yml) | GitHub Actions workflow that runs `--verify` and `--test` with no login. Copy it to `.github/workflows/` in your project |
| [`prompts/weather-card.md`](prompts/weather-card.md) | A staged prompt for your coding agent (wireframe → structure → content → detail) |

## Quick start

```bash
# 1. Install the Rive CLI (macOS / Linux)
curl -fsSL https://releases.rive.app/cli/install.sh | sh
export PATH="$HOME/.rive/bin:$PATH"
rive doctor

# 2. Create a project inside this repo
rive create myproject

# 3. Open the live preview (rebuilds on every save)
rive myproject

# 4. In another terminal, open the folder in Claude Code or Cursor and prompt it
#    (see prompts/weather-card.md)

# 5. Check the result
./scripts/rive-check.sh myproject
```

On Windows, install with PowerShell: `irm https://releases.rive.app/cli/install.ps1 | iex`. Homebrew also works: `brew install --cask rive-app/tap/rive-cli`.

You don't need `rive login` to create, preview, build or test locally. You only need it to publish, export a `.rev` or sync with your Rive account.

## Exit codes you can branch on

| Code | Meaning |
|---|---|
| 0 | OK |
| 1 | Build errors (also returned when a `--data` path doesn't match a property) |
| 2 | Bad flag or value |
| 3 | Not logged in |
| 6 | Tests failed (the build was fine) |
| 7 | A service couldn't be reached, safe to retry |
| 8 | CLI is below the published minimum, run `rive update` |

## Gotchas

- A screenshot without `--advance` shows the authored rest pose, because the state machine hasn't run yet.
- Screenshot paths resolve against your current directory, and the folder must already exist.
- Put an `--advance` between two clicks on the same control.
- `rive pull` overwrites your local scene, scripts and assets. Commit first.
- Files that contain scripts and go to the web must be built with `--publish`.

The official reference is in the [Rive docs](https://rive.app/docs).

## Need a Rive animator?

I'm Maxim, a Rive animator and motion designer with 10+ years of experience and 100+ projects. I create interactive mascots, animated logos and icons, and UI animations, with a clean developer handoff: clear view models, named states, and files ready for your runtime.

**See my work and get in touch at [hireriveanimator.com](https://hireriveanimator.com/).**

## License

MIT
