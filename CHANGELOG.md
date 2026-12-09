# Changelog

All notable changes to this project are listed here.
The format follows Keep a Changelog.
This project uses semantic versioning.

## [0.20.0] - 2026-12-07

Added

- A readable Bone Archer bolt cycle with windup, release, and recovery phases.
- A cyan aim beam that grows toward the hero before the bolt spawns.
- Line-of-sight cancellation when the hero hides during windup.
- A capture-ready showcase card for the ranged telegraph timing.
- Unit and integration tests for ranged phase timing and shot cancellation.

## [0.19.0] - 2026-11-29

Added

- Challenge codes in saved run history records.
- Main-menu history lines that show the canonical challenge code.
- Backward-compatible loading for history files without a challenge code.
- Unit and integration coverage for challenge record formatting and menu display.

## [0.18.0] - 2026-11-14

Added

- A readable Bonewalker melee attack with windup, impact, and recovery phases.
- An amber attack ring that grows before the damage window.
- A capture-ready showcase card for the attack timing.
- Unit and integration tests for deterministic phase timing and range cancellation.

## [0.17.0] - 2026-11-03

Added

- Shareable challenge codes with seed, generator version, and fixed modifiers.
- Four bounded challenge modifiers: Standard, Iron, Frenzy, and Gauntlet.
- Main-menu rule previews before challenge play.
- Challenge code display in the HUD and result screen.
- Unit and integration tests for challenge parsing, rules, menus, and reachability.

## [0.16.0] - 2026-10-22

Added

- A main-menu view for the five latest completed runs.
- Confirmed clearing from the main menu.
- Safe empty views for missing and corrupt history files.
- Integration coverage for active-run protection.

## [0.15.0] - 2026-10-01

Added

- Persistent storage for the five latest completed runs.
- Versioned JSON records in Godot's user-data directory.
- Safe handling for missing, malformed, and unknown-version data.
- A confirmed clear action on the result screen.
- Unit and integration tests for storage and reset behavior.

## [0.14.0] - 2026-09-11

Added

- A bounded in-session history for the five latest completed runs.
- Copied run counters for stable result records.
- Compact history entries on victory and defeat screens.
- Unit and integration tests for history ordering and retention.

## [0.13.0] - 2026-09-03

Added

- Interactive shrines in generated room interiors.
- Deterministic Might and Ward offers for three shards.
- Floor-only damage and defence buffs.
- Shrine prompts, procedural shrine art, and an activation cue.
- HUD state for active floor buffs.
- Unit and smoke coverage for shrine behavior.

## [0.12.0] - 2026-08-25

Added

- Run statistics for damage dealt, damage blocked, and bombs thrown.
- Result-screen counters that span all floors in a run.
- Unit and integration tests for counter reset and persistence.

## [0.11.0] - 2026-08-14

Added

- The Aegis Crest defensive item as a rare monster drop.
- Damage absorption calculation based on held Aegis Crests.
- Procedural pixel art for the Aegis Crest entity.
- Procedural resonant chime cue in the sound bank for picking up an Aegis Crest.
- HUD counter showing held Aegis Crests in the active loot panel.
- Unit and integration tests for defence scaling, pickups, and drop rates.

Changed

- Hero damage calculation now subtracts defence before applying health loss.
- Monster drop tables now include rare Aegis Crest loot entries.
- Floor transitions preserve hero defence stat across descent.
- Replaced deprecated test frame waiting methods with GUT process frame helpers.

## [0.10.0] - 2026-08-12

Added

- A capture-ready showcase frame in the main menu.
- A fixed Tidebound Archive preview with replay seed and run facts.
- A direct action to play the featured seed.
- A shared dungeon preview renderer for gallery and showcase views.

## [0.9.0] - 2026-08-04

Added

- A biome gallery in the main menu.
- Deterministic map previews for all five biomes.
- Palette swatches and common threat icons.
- Arrow-key and button navigation.
- Unit coverage for preview stability and solvability.

## [0.8.0] - 2026-08-04

Added

- A fifth biome, the Tidebound Archive.
- Winding galleries with larger rooms and more loops.
- A teal and amber palette for the new biome.
- A matching procedural music theme.
- Deterministic tests for biome rules and replay.

## [0.7.0] - 2026-08-04

Added

- A boss floor as the final floor of every run.
- The Warden, a two-phase boss that guards the exit.
- Melee slams and a three-bolt volley for the Warden.
- An enrage phase below half health.
- A boss health bar at the top of the screen.
- A relic item that the Warden drops on death.
- Victory on collecting the relic.
- An emblem item that boosts the hero's sword damage.
- A damage bonus that carries between floors.
- A boss music theme with a tense chord loop.
- A roar cue for the Warden's enrage.
- Pickup cues for the relic and the emblem.
- Art for the Warden, the relic, and the emblem.
- A sealed exit that opens when the boss falls.
- A camera shake when the Warden enrages.
- Unit tests for the boss spec, volley math, and loot items.
- Integration tests for the boss floor and the relic win.

Changed

- The exit no longer ends the final floor until the Warden dies.
- The beacon turns red while the Warden guards the exit.
- Monster drop tables now include a rare emblem entry.
- Emblems add damage to the hero's sword for the whole run.
- The boss theme replaces the biome theme on the final floor.

## [0.6.0] - 2026-08-04

Added

- Procedural sound effects generated entirely in code.
- Cues for attacks, hits, damage, deaths, shots, and impacts.
- Cues for bomb throws, bomb blasts, and door opens.
- A distinct pickup sound for every loot item.
- Stings for descent, victory, and defeat.
- A looping music theme for every biome.
- A menu theme that plays before a run starts.
- An audio controller with a pooled set of effect players.
- A waveform synthesis core with deterministic output.
- Unit tests for waveform math, the sound bank, and music themes.
- Smoke-test checks that every cue and every theme builds audio.

Changed

- The main scene now owns an audio controller node.
- The scene controller plays cues from its combat handlers.
- Music switches to the biome theme when a floor starts.
- Music stops when a run ends.

## [0.5.0] - 2026-08-04

Added

- A fourth biome, the Frost Vault, with icy generation rules.
- A new monster, the Hollow Wraith, that rushes the hero.
- A bomb consumable that monsters can drop.
- A thrown bomb with a fuse and a square blast radius.
- Bomb blast damage that scales with the hero's sword.
- HUD counters for shards and bombs.
- Art for the shard item.
- Unit tests for bomb flight and blast radius.
- Integration tests for bomb combat.

Changed

- Every monster drop table now includes a rare bomb entry.
- The input map has a throw action for keyboard and gamepad.

## [0.4.0] - 2026-08-04

Added

- A ranged monster, the Bone Archer, that fires bolts.
- A projectile system with deterministic tile-based flight.
- Line of sight checks across walls and locked doors.
- A bolt impact effect at the point of impact.
- Unit tests for line of sight and projectile flight.
- Integration tests for ranged combat.
- A smoke-test guard that checks monster specs and art exist.

Changed

- The crypt and ember stronghold monster tables now include archers.
- The world scene has a dedicated projectiles layer.

## [0.3.0] - 2026-08-03

Added

- Multi-floor descent across three floors.
- A floor counter in the HUD.
- Difficulty scaling for monsters on deeper floors.
- A heal between floors that keeps hero health.
- Loot that carries across floors.
- Run rules with deterministic per-floor seeds.
- Integration tests for the descent flow.

Changed

- Reaching the exit now descends until the final floor.
- Run summaries show the floor reached.
- Coins reset at the start of a new run.

## [0.2.0] - 2026-08-03

Added

- Full gamepad support for every action.
- Analog stick movement with a deadzone.
- Normalised diagonal movement speed.
- D-pad and stick bindings for all movement.
- Gamepad bindings for attack, pause, and new run.
- Control hints that match the active device.
- Unit tests for the input bindings and helpers.

## [0.1.0] - 2026-08-03

Added

- Seed-driven dungeon generation with three biomes.
- Rooms, corridors, locked doors, and keys.
- Monsters, melee combat, and drop tables.
- Deterministic replay from a seed string.
- Procedural tile art and a minimap.
- A headless test suite and a smoke test.
