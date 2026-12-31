# Initial build plan

**Stage 0 · Research and tooling only.** Game implementation has not started. See [the research index](reference/README.md) for evidence and [verification](verification.md) for unknown values.

## Required for version one

**Decision recorded 2026-12-31. Build the full RTS controls from the start.** A player must be able to command a squad, manage the camera, issue precise orders and cast abilities while a wave runs. The lottery supplies units to that environment. The [control checklist](rts/controls.md) is the release requirement. Every listed control must work on Windows and Linux in the first playable version. Milestones are internal development steps. If scope needs to shrink, reduce content variety and retain every control.

**Maintain at least 240 FPS on the hardest supported waves.** The [performance plan](performance.md) sets a maximum gameplay frame interval of 1/240 second (about 4.17 ms). Start measuring at M1 on Windows and Linux. Target hardware and resolution are still open. Preserve real-time game speed, input response, combat outcomes and every control as load increases.

1. Read [what SC2 supplies](reference/rts.md) to understand the interaction model and its sources.
2. Build [the control test board](rts/controls.md#first-test-board) and [combat simulation](rts/combat.md) together. All input paths need observable results from the first milestone.
3. Integrate the shop, bank, merges, waves and upgrades through the same commands. Verify [every control](rts/controls.md#version-one-sign-off), [combat fixture](rts/combat.md#first-version-checks) and [stress test](performance.md#repeatable-stress-tests) against the integrated game before calling it version one.

The exact key assignments, balance numbers, camera angle and combat parameters are proposed defaults. The requirement to include the complete controls is settled.

## Prototype visuals

**Decision recorded 2026-12-31. Prioritize gameplay for now.** Use simple shapes and solid colors throughout the prototype. Spend time on visuals only where they help players read the board, issue orders or understand a result. Defer custom models, textures, illustrations and decorative effects until the team revisits art direction.

- **Units and terrain.** Use Godot primitives such as capsules, boxes and simple polygons. Distinguish unit types by silhouette and ownership by color. Add a small facing marker where direction matters.
- **Combat and orders.** Use rings for selection and range, lines for paths and hitscan, moving dots for projectiles and flat outlines for ability areas. Keep release, travel and impact readable at gameplay zoom.
- **Interface.** Use flat 2D shapes, solid fills, bars and short labels for the HUD, minimap, command card, shop and menus. Pair important colors with a shape, symbol or label.

These examples leave the palette and final 2D or 3D presentation open. Keep visuals replaceable so changing a model later preserves selection, collision, attack timing and other gameplay rules.

## What should be fun?

Draw an imperfect set of defenders, find a combination worth building toward, then decide whether to spend the next payout on certainty, another draw or future buying power. A good run should include a moment when **keeping a weak unit is a smart play**. Losing should teach something useful for the next attempt.

The starting recommendation is one offline solo board for Windows and Linux, using Godot 4.8 standard and typed GDScript. Start with an elevated tactical view, movable camera, zoom, temporary rotation and interactive minimap. The two-developer workflow is independent of player count. Final art direction, 2D or 3D rendering, name and networking are open.

## Proposed differences and first decisions

| ID | Proposed rule for the first playable test | Why test it | What would change the decision |
| --- | --- | --- | --- |
| D1 | A short run of six timed waves, a clear result and one optional bonus wave. | Test the entire economy and restart cycle in minutes. | Expand once there is a meaningful choice by wave two and another later. |
| D2 | A loop track with controllable defenders, movement orders, automatic fire, focus fire and manual abilities. A lap is safe. Resolve living enemies at timeout. | Repeated passes reward positioning and leave recovery time. | If micromanagement dominates, tune acquisition, leash distance, formation spacing and patrols while retaining direct control. |
| D3 | Offer a cheap broad draw and a pricier focused draw. Publish the pool, odds and next unlock. Allow one unwanted draw per wave to be reserved as a wildcard ingredient. | Test how much agency a bad roll needs. | Compare with the same seeds and no wildcard. If reserving always wins, adjust its opportunity cost. |
| D4 | Use two original unit families, four base types and three recipes. Include a matching pair, a mixed pair and a follow-up recipe with overlapping demand. | Create a real choice without memorizing a chart. | Add a rank requirement only if basic recipes are already readable. |
| D5 | Offer family research as a reliable upgrade, a bounded savings option and separate actions for individual unit upgrades. | Make it possible to improve a weak board without another lucky ticket. | If everyone saves, return income later or reduce the ceiling. |
| D6 | Keep cumulative profile XP. Pay SP at explicit XP milestones. Spend it between runs on a small, refundable specialty set. Show the source of every point. | Easy to explain, debug and rebalance. The original conversion is unverified. | Compare a blank save with a developed one. Reduce permanent power if choices disappear. |
| D7 | Make a confirmed clear permanent even if the bonus wave fails. Keep saves on the machine, versioned and recoverable. | Reward experimentation after a win. | Revisit only with a separate competitive mode or new save requirements. |

The wildcard in D3 is an original experiment. A reserved unit leaves the field and loses its current firepower. For the test it can fill one missing base ingredient in a mixed recipe only. It cannot satisfy both sides or count as a promoted unit. This creates a recovery option we can turn off independently.

## First playable sequence

1. Survey the loop, save a camera location and set a home rally point. Preview the wave, available currencies and next income threshold. Give the player enough opening resources for multiple basic draws.
2. Show ticket cost and possible outcomes. Spawn new defenders at home, honor the rally and highlight changed recipes without taking over the player's selection or camera.
3. Box-select a squad, assign a group and queue a route. Hold one defender on a bend, have another attack-move, then focus a priority target and use an ability from a mixed selection. Keep shop and bank shortcuts available.
4. During combat show track direction, remaining time, pending spawns, living enemies, lives and predicted losses. Make shot release, projectile travel, impact and cooldown visually distinct.
5. When a recipe is possible, preview the exact inputs, result, family bonuses and lost alternatives. Confirm deliberately. Preserve unrelated orders, update groups and resolve shots already in flight.
6. At settlement, show kills, earned currency, remaining lives, XP, SP progress and the next decision. Explain losses. Offer specialty upgrades and a retry with the previous seed available for comparison.

### Example decision for a paper test

Use abstract types A, B, C and D. Show the player two A units and one B. Offer **A + A → E**, **A + B → F** and **E + B + C → G**. The first option sacrifices two firing positions but preserves the route to G. The second uses the only B and helps immediately against a dense wave. Waiting leaves three attackers and a chance to draw C. D is useful for reliable single-target fire and as a candidate for the reserve option. Ask which action they would take and what information they needed.

These are original test placeholders. No reference unit identities, recipes, faction names, art or UI layout are required.

## Milestones for two developers

Start implementation only on a later request. Each row is a proposed piece of work that can be demonstrated and reviewed independently. Agree on the event names and a tiny sample state together before working separately.

| Milestone | Developer A | Developer B | Done when |
| --- | --- | --- | --- |
| M0 · Current | Review rules and combat fixtures | Review setup and all control IDs | Both machines can import the same commit. The team knows the first test scenario. |
| M1 · RTS board | Orders, movement, collision, targeting, weapon delivery, abilities, timed wave and seeded stress fixtures | Entire control checklist, tactical camera, minimap, groups, command card, HUD, remapping and frame measurements | Exercise every control on the sample board. Run combat fixtures and record headless and rendered baselines. Use test inventories and profiles until full content is connected. |
| M2 · Shop | Integer balances, seeded draws, kill thresholds, savings, home powers, rank, enhancement and family upgrades | Shop, rally, deployment, selection feedback and explanations for disabled actions | Buying, spending and new arrivals leave current squad orders intact. The seed reproduces awards. |
| M3 · Recipes | Eligibility, field and bank locations, protected ingredients, reserve, sale and atomic merge | Bank routing, recipe browser, selection and group changes, preview, cancel and confirm | The example decision works. No double consumption, stale group IDs or lost released shots. |
| M4 · Run | Wave schedule, clear flag, loss handling, optional bonus and settlement records | Intermission, end screen, retry and seed display | A full run and retry work. A loss after clearing retains the clear. |
| M5 · Profile | XP milestones, earned/spent SP, specialty ranks, title and loadout choices, resilient saves | Progress breakdown, upgrade previews, refunds and next-run comparison | Restart after a loss or clear. Credit progress once and show each effect on the next run. Preserve user bindings. |
| M6 · Version one | Replay command logs and seeds, run combat tests and profile slow frames | Exercise every control under peak load on Windows and Linux | Both developers record results against the agreed hardware. All controls work and the hardest supported waves meet the 240 FPS minimum. |

No permanent assignment is implied. Keep simulation changes and player-facing scenes in separate files. Choose one owner of the shared parent scene and `project.godot` per change. [Collaboration workflow](../CONTRIBUTING.md)

## Suggested Godot boundaries

Create these directories when a milestone needs them. Keep game logic runnable in a headless test with no scene tree dependencies beyond the test runner.

| Boundary | Contents and ownership |
| --- | --- |
| `game/input/` | Resolve gestures and editable bindings, selection, control groups and targeting context. Submit semantic orders with stable IDs and a board-space target. |
| `game/rules/` | Typed GDScript for clock, orders, movement, acquisition, effects, economy, recipes and settlement. Return events or a rejection with a reason. |
| `game/content/` | Reviewed text resources for waves, tickets, defender types, recipes and specialties. Give definitions stable IDs and keep runtime counters off shared resources. |
| `game/board/` and `game/ui/` | Camera, minimap, picking, order previews, command card and panels. Draw from state and animate results. Visual randomness is independent of gameplay rolls. |
| `game/profile/` | Save format, version migrations and load validation. Store data under `user://`. Keep a last-known-good copy. |
| `tests/` | Small headless GDScript suites, fixed seeds, example profiles and replayable commands. Add these to both CI platforms with M1. |

### Godot implementation notes

- Define editable actions with [InputMap and InputEvent](https://docs.godotengine.org/en/stable/tutorials/inputs/inputevent.html). Let GUI controls handle their gestures. Route unconsumed board events through `_unhandled_input`. Gate continuous polling for panning while text, modals or focus loss block world input. Share one action handler across keys and buttons.
- Use one board coordinate system. With [Camera2D](https://docs.godotengine.org/en/stable/classes/class_camera2d.html) invert the canvas transform. With [Camera3D](https://docs.godotengine.org/en/stable/classes/class_camera3d.html) intersect a projected screen ray with the field. Share world-to-screen projection across picking, selection boxes, previews and the minimap. Recompute after a resize or camera change.
- Keep simulation decisions on fixed ticks. [Navigation agents](https://docs.godotengine.org/en/stable/tutorials/navigation/navigation_using_navigationagents.html) can assist with paths and avoidance. Define destination slots, blocked-order resolution, target ties and formation rules explicitly. Check repeated command logs across platforms before relying on reproducibility.
- Measure targeting, damage, secondary effects, movement, UI and rendering separately. Cache derived stats until modifiers change. Query nearby targets and [revalidate each shot](rts/combat.md#avoid-wasted-attacks) against current life state before committing it. A tower must never fire at an enemy that another tower has already killed.
- Run headless GDScript tests for queue semantics, target validation, timing and resource effects. Use real input sessions for camera feel, focus, pointer capture and feedback. The existing CI import check does not test play.

### State and transaction rules

- **Content** defines unit ID, family, tier and attack stats. A ticket links costs, weighted entries and unlocks. A recipe lists required ingredients, counts and conditions, with an output ID. A specialty defines unlock, effect, price curve, cap and application time.
- **Profile** holds save version, total XP, permanent SP grants, chosen ranks, permanent unlocks and credited settlement IDs. Compute available SP from grants minus allocations at recorded costs. If prices change, migrate the costs or refund once.
- **Run** holds run ID, rules revision, seed, separate random streams, wave, phase, outstanding spawns, lives, balances, family upgrades, inventory and clear state. Take a snapshot of relevant profile effects at run start.
- **Instance** holds a unique ID, definition ID, owner, field or storage state, position, facing, footprint, order queue, anchor, target, weapon timers, effects, ability resources and protection. A reserved ingredient cannot simultaneously be firing.
- **Purchases** validate phase, eligibility, room and funds first. A rejection changes neither the wallet nor the random stream. A valid purchase spends and grants together. Roll with integer weights, reject negative or all-zero pools, and derive displayed probabilities from those weights.
- **Merges** bind distinct eligible instances. Preview and confirm against the same state revision. If the board changed, recalculate and ask again. Remove inputs and create the result in one operation.
- **Timing** follows the [combat tick order](rts/combat.md#tick-order-and-lottery-interactions). A last-tick kill counts. A projectile still in flight cannot prevent a leak. Early clear requires zero scheduled and zero living enemies. Resolve a fatal loss before granting a new clear. Record a previous clear independently.
- **Saving** commits each settlement ID and its rewards in the same versioned record. Write and validate a temporary file, keep a backup, and recover explicitly on corruption. Never silently replace a damaged profile with a blank one.

## Acceptance examples for later implementation

Run these alongside the mandatory [control cases](rts/controls.md) and [combat cases](rts/combat.md#first-version-checks). These small numbers are test fixtures, separate from balance data and historical map values.

| Check | Given and action | Expected result |
| --- | --- | --- |
| Rounds | Three lives, two scheduled groups. Kill the first before the second spawns. Leave two alive at timeout. | No early clear in the gap. One life remains. Settlement fires once. |
| Deadline | One life, one enemy. A lethal hit arrives on the final step. | No lost life. Moving that hit one step later produces a loss. |
| Lottery | Weights 2, 0, 3 with input offsets 0 through 4. | A, A, C, C, C. B never appears. A rejected purchase consumes no offset. |
| Income | One credit per four kills, six qualifying kills over two waves. | One credit awarded, two kills carried over. Two more award exactly one additional credit. |
| Upgrades | Buy one family upgrade, then acquire another member. | Both existing and future members gain it once. Another family is unchanged. |
| Merge | Two A units with one protected. Request A + A twice. | First fails cleanly. Unprotect and merge. A repeated stale confirmation grants nothing. |
| XP and SP | 95 XP, milestone at 100 grants two SP. Add 10 XP. Reload and replay the settlement. | 105 XP and two SP. Buy a one-point rank and keep 105 XP with one point available. |
| Persistence | Corrupt the newest save with a valid backup present. | Offer recovery and retain the original for diagnosis. No duplicate grants on retry. |

## Possible expansions after version one

Additional recipe tiers, more equipment, deeper endless scaling, online co-op and external account systems each introduce separate balance and testing costs. These content and service choices do not defer any controls. The first playable version must support every interaction in the checklist, including bank, progression, communication and ability controls.
