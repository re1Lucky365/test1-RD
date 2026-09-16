# Exel FPS (Roblox)

A minimal FPS starter built for Rojo. One hitscan weapon ("Blaster"), server-authoritative
damage, a leaderboard (Kills/Deaths), a stationary practice target, and a simple health HUD.

## Project layout

```
default.project.json          Rojo project definition (instance tree + non-script objects)
src/ServerScriptService/
  WeaponServer.server.lua      Validates fire requests, raycasts, applies damage
  PlayerSetup.server.lua       Creates leaderstats (Kills/Deaths) per player
  DamageTracker.server.lua     Awards kills/deaths on death, respawns the practice dummy
src/StarterPlayerScripts/
  HUD.client.lua                Builds and updates the on-screen health bar
src/Blaster/
  LocalScript.client.lua        Client-side fire input, tracer effect, aim raycast
```

The gun ("Blaster" Tool), the baseplate, spawn point, and the test dummy are all defined
directly in `default.project.json` as non-script instances, so the whole place is playable
with no manual building in Studio.

## One-time setup

1. Install [Aftman](https://github.com/LPGhatguy/aftman) if you don't have it.
2. From this folder, run:
   ```
   aftman install
   ```
   This installs the pinned Rojo version from `aftman.toml`.
3. In Roblox Studio, install the **Rojo** plugin from the Toolbox/Marketplace (search "Rojo").

## Running it

1. Start the Rojo server from this folder:
   ```
   rojo serve
   ```
2. In Roblox Studio, open a new baseplate place (or any place), open the **Rojo** plugin panel,
   and click **Connect** (default `localhost:34872`).
3. Rojo will sync in the whole tree (scripts, gun, HUD, baseplate, spawn, dummy).
4. Press **Play** in Studio to test: click to shoot the practice dummy, watch its health drop,
   and check your Kills count go up in the leaderboard once it dies (it respawns after 3s).

## How the weapon works

- Client (`LocalScript.client.lua`) fires a ray from the gun's `Handle` toward the mouse hit
  point purely for its own tracer effect, then sends `origin`/`direction` to the server.
- Server (`WeaponServer.server.lua`) re-does the raycast itself — it never trusts client-reported
  hits — applies a fire-rate cooldown per player, and only then calls `Humanoid:TakeDamage`.
- The server also relays a tracer effect (`FireEffect`) to every other client so everyone sees
  everyone else's shots.

## Known limitations / good next steps

- No ammo/reload — the gun fires as fast as the cooldown allows. Add an `ammo` IntValue or
  attribute on the Tool and check it server-side before allowing a shot.
- No lag compensation — hit detection is a straight server-side raycast at the moment the
  server receives the request, so fast-moving targets can be under-registered at high ping.
- Single weapon, free-for-all only — there's no team system. Roblox's `Teams` service is the
  natural next step if you want team-based modes.
