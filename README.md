# Lottery defense game

An original Godot project about drawing defenders, choosing which ones to combine, and deciding when to invest in the next wave. Inspired by the StarCraft II Arcade map *Solo Lottery Defense*.

**Stage 0 · Research and setup.** There is no playable build or main scene yet. The [initial build plan](docs/plan.md) proposes a short solo test. The team has not locked in its balance, camera or art style.

## Start here

| I want to… | Open |
| --- | --- |
| Get the editor running, work on a branch or pair live | [Two-developer setup](CONTRIBUTING.md) |
| Decide what to build first and how to test it | [Decisions, milestones and acceptance examples](docs/plan.md) |
| Understand what the original map does | [Research overview and sources](docs/reference/README.md) |
| Study waves, enemies, combat, victory and alternate modes | [Run and combat](docs/reference/run.md) |
| Study ticket costs, interest, gas, storage, recipes and rank | [Economy and units](docs/reference/economy-and-units.md) |
| Study XP, SP, specialties, titles and gear | [Progression](docs/reference/progression.md) |
| Verify a disputed number or document a playthrough | [Open questions and observation sheet](docs/verification.md) |
| Continue work with a coding assistant | [Agent guidance](AGENTS.md) |

## Quick start

Install **Git** and [Godot 4.8 stable, standard build](https://godotengine.org/download/archive/4.8-stable/). Clone the repository. Import `project.godot` in the Project Manager or run the commands below from the checkout. The Windows launcher can find both extracted Godot executables in `.tools`. On either platform, `GODOT_BIN` can point to the full executable path.

| Task | Windows PowerShell or Command Prompt | Linux |
| --- | --- | --- |
| Check a clean import | `.\tools\godot.cmd check` | `tools/godot.sh check` |
| Open the editor | `.\tools\godot.cmd edit` | `tools/godot.sh edit` |

[GitHub Actions](https://github.com/dlmarvin/game/actions/workflows/godot.yml) checks both platforms. The check runs in GDScript with a temporary project copy and editor plugins disabled. The interactive editor includes YHDE 0.7.7 for optional live work. GitHub holds the shared history. Read [the pairing steps](CONTRIBUTING.md#live-editing-with-yhde) before connecting a working copy to a room.
