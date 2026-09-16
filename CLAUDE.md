# Exel FPS — project conventions for Claude Code

This file is read automatically by Claude Code for anyone working in this repo. Keep it
short and current — it's the fastest way to get a teammate's Claude session up to speed
without re-explaining the project every session.

## What this is

A Roblox FPS built with [Rojo](https://rojo.space) — code lives here as plain files and
syncs into Roblox Studio, instead of being edited inside Studio directly. See `README.md`
for the full setup/run instructions (installing Aftman/Rojo, connecting the Studio plugin).

## Team roles

- **Scripter** — everything under `src/`, plus `default.project.json`'s script wiring.
- **Builder** — the non-script instances in `default.project.json` (parts, tools, the
  test map). If the map grows past a few placeholder parts, it should move to a `.rbxm`
  model file built in Studio and referenced from `default.project.json` instead of being
  hand-written as JSON — ask before doing this since it changes the workflow.
- **UI/GFX artist** — `src/StarterPlayerScripts/HUD.client.lua` for in-game UI, plus the
  game's Roblox thumbnail/icon (kept outside this repo, uploaded via the Creator Dashboard).

## Running it

```
rojo serve
```
then connect from the Rojo Studio plugin. Full details in `README.md`.

## Conventions

- Server code lives in `src/ServerScriptService/`, one file per system (weapon handling,
  leaderboard, damage tracking) — don't merge unrelated systems into one script.
- Client code that belongs to a specific Tool lives inside that tool's own folder
  (see `src/Blaster/`), not in `StarterPlayerScripts` — keeps weapons self-contained if we
  add more later.
- All damage/hit validation happens server-side (`WeaponServer.server.lua`). Never trust
  a client-reported hit or damage amount — re-raycast on the server.
- Non-script instances (parts, tools, folders) are defined in `default.project.json` using
  Rojo's `$className`/`$properties` syntax. **Use `Color` (Color3), not `BrickColor`** —
  Rojo 7.4.4 has a bug where the `BrickColor` property wrapper produces a misleading
  "no project file was found" build error instead of a real one.

## Subagents

`.claude/agents/` defines three specialized subagents anyone's Claude Code session can
delegate to (via the Agent tool, or by asking Claude to use them): `roblox-scripter` for
Luau gameplay code, `roblox-builder` for `default.project.json`/map changes, and
`roblox-qa` for reviewing changes before a PR (exploit checks, build verification). They
encode the same conventions as this file plus the current Rojo `BrickColor` gotcha.

## Git workflow

- `main` is always in a working state — don't commit anything that fails to `rojo build`.
- Branch per feature/system (e.g. `feature/reload-system`, `feature/team-spawns`), PR into
  `main`.
- Build artifacts (`*.rbxl`, `*.rbxlx`, `sourcemap.json`) are gitignored — never commit them.
