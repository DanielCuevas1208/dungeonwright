# Roadmap

This roadmap tracks shipped work and the next release slice.

## 0.20.0 - Ranged enemy telegraphs

- Added a fixed Bone Archer bolt cycle with windup, release, and recovery phases.
- Added a cyan aim beam that grows toward the hero before the bolt fires.
- Added line-of-sight cancellation at the release boundary.
- Added deterministic timing tests and a capture-ready showcase card.

## 0.19.0 - Challenge run records

- Saved challenge codes appear in persistent run history entries.
- The main-menu history view shows the canonical code instead of the bare seed.
- Older history files load with an empty challenge code.

## 0.18.0 - Readable enemy telegraphs

- Added a fixed Bonewalker melee cycle with windup, attack, and recovery phases.
- Added an amber attack ring that grows before damage and changes at impact.
- Added range checks at the attack boundary, so moving away avoids damage.
- Added deterministic timing tests and a capture-ready showcase demonstration.

## 0.17.0 - Seeded challenges

- Added shareable codes with seed, generator version, and four fixed modifiers.
- Added Standard, Iron, Frenzy, and Gauntlet modifiers.
- Added rule previews before play.
- Added challenge code visibility in the HUD and result screen.
- Added deterministic code, rules, menu, and reachability tests.

## 0.16.0 - Main-menu run history

- Added a pre-run history view.
- Added safe loading for missing and corrupt history files.
- Added confirmed clearing from the main menu.

## 0.15.0 - Persistent run records

- Saved the five latest completed runs between launches.
- Added versioned JSON storage under Godot's user-data directory.
- Added safe handling for missing, malformed, and unknown-version data.
- Added a confirmed clear action on the result screen.
- Added unit and integration coverage for storage and reset behavior.

## 0.14.0 - Run history

- Added a bounded history for the five latest completed runs.
- Added copied run counters for stable result records.
- Added compact history entries to the victory and defeat overlay.
- Added tests for ordering, retention, copying, and result display.

## 0.13.0 - Interactive shrines

- Added deterministic room-interior shrine placement.
- Added Might and Ward offers that cost three shards.
- Added floor-only damage and defence buffs.
- Added interaction prompts, activation audio, and procedural shrine art.
- Added deterministic unit and smoke coverage.

## 0.12.0 - Run statistics

- Added damage dealt, damage blocked, and bombs thrown counters.
- Kept counters across floor descent.
- Reset counters at the start of each run.
- Added result-screen summary lines.
- Added deterministic unit and integration coverage.

## Released

### 0.11.0 - Aegis Crest

- Added the Aegis Crest defensive item.
- Added damage absorption that scales with held crests.
- Added procedural crest pixel art and pickup audio.
- Added HUD armour counters and carried defence between floors.
- Added unit and integration tests for defence and drops.

### 0.10.0 - Showcase Frame

- Added a capture-ready frame to the main menu.
- Added a fixed Tidebound Archive preview.
- Added replay seed, map facts, and reachability status.
- Added a direct action to play the featured seed.

### 0.9.0 - Biome Gallery

- Added a browseable gallery to the main menu.
- Added deterministic map previews for every biome.
- Added palette swatches and common threat icons.
- Added tests for stable previews and solvability.

### 0.8.0 - Tidebound Archive

- Added a fifth biome.
- Added winding galleries with larger rooms.
- Added a high-loop exploration layout.
- Added a teal and amber palette.
- Added a matching ambient music theme.
- Added deterministic biome tests.

### 0.7.0 - The Warden

- Added the sealed boss floor.
- Added the Warden and its enrage phase.
- Added relic victory and emblem damage.
- Added boss music and the health bar.

### 0.6.0 - Procedural Audio

- Added generated sound effects.
- Added looping themes for every biome.

### 0.5.0 - Frost Vault

- Added the Frost Vault.
- Added the Hollow Wraith.
- Added bombs and area damage.

### 0.4.0 - Ranged Combat

- Added archers and dodgeable bolts.
- Added line-of-sight checks.

### 0.3.0 - Multi-Floor Runs

- Added three-floor runs.
- Added deterministic floor seeds.

## Milestones

### history-menu

Status: complete.

User-visible outcome: Players can review saved runs before starting a new run.

Bounded deliverable: Main-menu history view with versioned loading and confirmed clearing.

Acceptance criteria:

- The menu shows the five newest completed runs.
- Missing and corrupt files show an empty history.
- Opening history does not start or change a run.
- Clearing requires confirmation and writes an empty versioned store.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

### seeded-challenges

Status: complete.

User-visible outcome: Players can replay a shareable challenge with fixed rules.

Bounded deliverable: Encode the seed, generator version, and bounded modifiers in a challenge code.

Acceptance criteria:

- Challenge codes round trip without data loss.
- Fixed codes reach the same generated dungeon.
- The challenge rules appear before play.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

Evidence: `tests/unit/test_seeded_challenge.gd` and `tests/integration/test_seeded_challenge.gd` pass in the full GUT suite.

### enemy-telegraphs

Status: complete.

User-visible outcome: One enemy attack pattern becomes readable before damage arrives.

Bounded deliverable: Add windup, attack, and recovery states with matching visual feedback.

Acceptance criteria:

- State timing is deterministic.
- Damage occurs only during the attack window.
- Headless tests cover state timing and damage windows.
- The Bonewalker shows a growing amber ring during windup.
- The showcase demonstrates the same attack timing before play.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

Evidence: `tests/unit/test_enemy_attack_pattern.gd`, `tests/integration/test_enemy_telegraph.gd`, and `tests/unit/test_showcase.gd` pass.

### challenge-history

Status: complete.

User-visible outcome: Players can identify challenge runs after they finish.

Bounded deliverable: Store and display the canonical challenge code in saved run records.

Acceptance criteria:

- Challenge records show the code in the main-menu history view.
- Older history files still load without a challenge code.
- Clearing history removes challenge records with the existing confirmation.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

Evidence: `tests/unit/test_run_history.gd` and `tests/integration/test_menu_history.gd` pass in the full GUT suite.

### telegraph-variety

Status: complete.

User-visible outcome: Players can read a second enemy attack pattern before damage arrives.

Bounded deliverable: Add one ranged or boss telegraph that reuses the timed attack-cycle contract.

Acceptance criteria:

- The second pattern has a fixed windup, damage window, and recovery.
- Visual feedback identifies the attack source and impact timing.
- Headless tests cover timing and cancellation when the target leaves the danger area.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

Evidence: `tests/unit/test_enemy_attack_pattern.gd`, `tests/integration/test_enemy_telegraph.gd`, `tests/integration/test_ranged_combat.gd`, and `tests/unit/test_showcase.gd` pass in the full GUT suite.

### warden-telegraph

Status: planned.

User-visible outcome: Players can read the Warden bolt volley before bolts spawn.

Bounded deliverable: Add a boss volley telegraph that reuses `EnemyAttackPattern` and shows a fan of aim beams.

Acceptance criteria:

- The volley uses fixed windup and release timing.
- Visual feedback shows each bolt direction before spawn.
- Headless tests cover timing and cancellation when line of sight breaks during windup.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

### challenge-history-export

Status: planned.

User-visible outcome: Players can copy a challenge code from a saved history entry.

Bounded deliverable: Add a copy action on main-menu history rows that contain a challenge code.

Acceptance criteria:

- Rows with a code show a copy control.
- The clipboard receives the canonical code string.
- Opening history or copying never starts or changes a run.

Verification: `godot --headless --path . -s addons/gut/gut_cmdln.gd -gdir=res://tests -ginclude_subdirs -gexit`

## Scope rules

- Keep generation deterministic.
- Keep every exit reachable.
- Add tests for new behavior.
- Record user-facing changes in the changelog.
