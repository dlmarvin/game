# Initial build plan

**Stage 0 · Research and tooling only.** No game implementation has been approved or started here. These are proposals for a new game. For evidence about the reference, see [the research index](reference/README.md). For unknown values, see [verification](verification.md).

## What should be fun?

Draw an imperfect set of defenders, find a combination worth building toward, then decide whether to spend the next payout on certainty, another draw or future buying power. A good run should include a moment when **keeping a weak unit is a smart play**. Losing should teach something useful for the next attempt.

The starting recommendation is one offline solo board for Windows and Linux, using Godot 4.8 standard and typed GDScript. The two-developer workflow is independent of player count. Camera, final art direction, name, networking and release platforms are open. A top-down placeholder view could test the decisions before choosing 2D or 3D production assets.

## Proposed differences and first decisions

| ID | Proposed rule for the first playable test | Why test it | What would change the decision |
| --- | --- | --- | --- |
| D1 | A short run of six timed waves, a clear result and one optional bonus wave. | Test the entire economy and restart cycle in minutes. | Expand once there is a meaningful choice by wave two and another later. |
| D2 | A loop track with movable defenders that automatically attack in range. A lap is safe. Resolve living enemies at timeout. | Repeated passes reward positioning and leave recovery time. | If moving units dominates play, test a few fixed sockets first. |
| D3 | Offer a cheap broad draw and a pricier focused draw. Publish the pool, odds and next unlock. Allow one unwanted draw per wave to be reserved as a wildcard ingredient. | Test how much agency a bad roll needs. | Compare with the same seeds and no wildcard. If reserving always wins, adjust its opportunity cost. |
| D4 | Use two original unit families, four base types and three recipes. Include a matching pair, a mixed pair and a follow-up recipe with overlapping demand. | Create a real choice without memorizing a chart. | Add a rank requirement only if basic recipes are already readable. |
| D5 | Give a second run currency one deterministic use, family research. Add a bounded savings option after draw versus upgrade is interesting. | Make it possible to improve a weak board without another lucky ticket. | If everyone saves, return income later or reduce the ceiling. |
| D6 | Keep cumulative profile XP. Pay SP at explicit XP milestones. Spend it between runs on a small, refundable specialty set. Show the source of every point. | Easy to explain, debug and rebalance. The original conversion is unverified. | Compare a blank save with a developed one. Reduce permanent power if choices disappear. |
| D7 | Make a confirmed clear permanent even if the bonus wave fails. Keep saves on the machine, versioned and recoverable. | Reward experimentation after a win. | Revisit only with a separate competitive mode or new save requirements. |

The wildcard in D3 is an original experiment. A reserved unit leaves the field and loses its current firepower. For the test it can fill one missing base ingredient in a mixed recipe only. It cannot satisfy both sides or count as a promoted unit. This creates a recovery option we can turn off independently.

## First playable sequence

1. Preview the wave, available currencies, field and next income threshold. Give the player enough opening resources for multiple basic draws.
2. Show the ticket price and possible results before purchase. Reveal what arrived, deploy it and highlight recipes that gained an ingredient.
3. During combat show track direction, remaining time, pending spawns, living enemies, lives and predicted losses if time ran out now. Allow repositioning and spending.
4. When a recipe is possible, preview the exact inputs, result, affected family bonuses and lost alternatives. Require a deliberate confirmation. Protected units stay out of automatic selection.
5. At settlement, show kills, earned currency, remaining lives, XP, SP progress and the next decision. A defeat should explain which enemies remained and what could have changed the result.
6. After the run, expose a choice among specialty upgrades and offer a retry. Keep the previous seed available for comparison.

### Example decision for a paper test

Use abstract types A, B, C and D. Show the player two A units and one B. Offer **A + A → E**, **A + B → F** and **E + B + C → G**. The first option sacrifices two firing positions but preserves the route to G. The second uses the only B and helps immediately against a dense wave. Waiting leaves three attackers and a chance to draw C. D is useful for reliable single-target fire and as a candidate for the reserve option. Ask which action they would take and what information they needed.

These are original test placeholders. No reference unit identities, recipes, faction names, art or UI layout are required.

## Milestones for two developers

Start implementation only on a later request. Each row is a proposed piece of work that can be demonstrated and reviewed independently. Agree on the event names and a tiny sample state together before working separately.

| Milestone | Developer A | Developer B | Done when |
| --- | --- | --- | --- |
| M0 · Current | Review rules and uncertain values | Review setup and paper decisions | Both machines can import the same commit. The team has reviewed D1–D7. |
| M1 · One wave | Time steps, spawn list, circular movement, targeting, damage and settlement | Board view and a test HUD driven by example state | One defender attacks, an empty gap does not clear the wave, a survivor costs one life and restart resets everything. |
| M2 · Shop | Integer balances, seeded draws, kill thresholds and family upgrade | Shop preview, placement, currency display and explanations for disabled actions | A player can buy, place, upgrade and recover from an unaffordable action. The seed reproduces the same awards. |
| M3 · Recipes | Eligibility, instance selection, protected ingredients, reserve and atomic merge | Recipe browser, missing counts, preview, cancel and confirm | The example decision works. The same input cannot be consumed twice. |
| M4 · Run | Wave schedule, clear flag, loss handling, optional bonus and settlement records | Intermission, end screen, retry and seed display | A full run and retry work. A loss after clearing retains the clear. |
| M5 · Profile | XP milestones, earned/spent SP, specialty ranks and resilient saves | Progress breakdown, purchase preview, refunds and next-run comparison | Restart the application after a loss or clear. Progress is credited once. A new run applies the purchased effect once. |
| M6 · Balance | Replay fixed seed batches, profile slow frames and log results | Observe first-time play and check Windows and Linux input, scaling and readability | Document actual decision points, weak seeds and frame-time spikes before expanding. |

No permanent assignment is implied. Keep simulation changes and player-facing scenes in separate files. Choose one owner of the shared parent scene and `project.godot` per change. [Collaboration workflow](../CONTRIBUTING.md)

## Suggested Godot boundaries

Create these directories when a milestone needs them. Keep game logic runnable in a headless test with no scene tree dependencies beyond the test runner.

| Boundary | Contents and ownership |
| --- | --- |
| `game/rules/` | Typed GDScript for clock, targeting, economy, recipes and settlement. Accept explicit commands. Return events or a rejection with a reason. |
| `game/content/` | Reviewed text resources for waves, tickets, defender types, recipes and specialties. Give definitions stable IDs and keep runtime counters off shared resources. |
| `game/board/` and `game/ui/` | Small instanced scenes. Draw from state, send actions by ID, show feedback and animate results. Visual randomness is independent of gameplay rolls. |
| `game/profile/` | Save format, version migrations and load validation. Store data under `user://`. Keep a last-known-good copy. |
| `tests/` | Small headless GDScript suites, fixed seeds, example profiles and replayable commands. Add these to both CI platforms with M1. |

### State and transaction rules

- **Content** defines unit ID, family, tier and attack stats. A ticket links costs, weighted entries and unlocks. A recipe lists required ingredients, counts and conditions, with an output ID. A specialty defines unlock, effect, price curve, cap and application time.
- **Profile** holds save version, total XP, permanent SP grants, chosen ranks, permanent unlocks and credited settlement IDs. Compute available SP from grants minus allocations at recorded costs. If prices change, migrate the costs or refund once.
- **Run** holds run ID, rules revision, seed, separate random streams, wave, phase, outstanding spawns, lives, balances, family upgrades, inventory and clear state. Take a snapshot of relevant profile effects at run start.
- **Instance** holds a unique ID, definition ID, location and protection. Add rank, experience and enhancement fields only when those systems exist. A reserved ingredient cannot simultaneously be firing.
- **Purchases** validate phase, eligibility, room and funds first. A rejection changes neither the wallet nor the random stream. A valid purchase spends and grants together. Roll with integer weights, reject negative or all-zero pools, and derive displayed probabilities from those weights.
- **Merges** bind distinct eligible instances. Preview and confirm against the same state revision. If the board changed, recalculate and ask again. Remove inputs and create the result in one operation.
- **Timing** uses fixed simulation steps. Resolve due spawns and hits, credit deaths once, then assess the deadline. A last-tick kill counts. Early clear requires zero scheduled and zero living enemies. Resolve a fatal loss before granting a new clear. Record a previous clear independently.
- **Saving** commits each settlement ID and its rewards in the same versioned record. Write and validate a temporary file, keep a backup, and recover explicitly on corruption. Never silently replace a damaged profile with a blank one.

## Acceptance examples for later implementation

These small numbers are test fixtures, separate from balance data and historical map values.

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

## Defer until the short loop works

Complex rerolls, destructive enhancement, a unit warehouse, passive income compounding, race betting, late equipment, endless scaling, online co-op and external account perks each introduce separate balance and testing costs. Add one only when its decision improves a measured problem. Multiplayer development and real-time editor collaboration have different requirements.
