# Lottery defense game

An original real-time strategy defense game inspired by the StarCraft II Arcade map *Solo Lottery Defense*. Draw defenders, command them as a squad, combine units and decide when to invest in the next wave.

**Stage 0 · Research and setup.** There is no playable build or main scene yet. The [initial build plan](docs/plan.md) starts with a controllable squad and a tactical camera. **All [RTS controls](docs/rts/controls.md) are required in version one** on Windows and Linux. For now, use [simple shapes, flat UI and solid colors](docs/plan.md#prototype-visuals) so development time goes toward gameplay.

**Performance requirement.** Version one must sustain [at least 240 FPS](docs/performance.md) even on the hardest supported waves. We will measure this from the first playable board. Hardware targets and measured results are still pending.

## Start here

| I want to… | Open |
| --- | --- |
| Get the editor running, work on a branch or pair live | [Two-developer setup](CONTRIBUTING.md) |
| Decide what to build first and how to test it | [Decisions, milestones and acceptance examples](docs/plan.md) |
| Implement or test selection, commands, camera, minimap, hotkeys and command cards | [Required version-one controls](docs/rts/controls.md) |
| Implement movement, target selection, hitscan, projectiles and abilities | [Combat rules and timing tests](docs/rts/combat.md) |
| Avoid wasted attacks and measure performance on difficult waves | [Frame budget, profiling and stress tests](docs/performance.md) |
| Check which interactions the SC2 engine supplies | [RTS source research](docs/reference/rts.md) |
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
