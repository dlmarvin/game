# RTS movement, weapons and abilities

[Control checklist](controls.md) · [Performance plan](../performance.md) · [Source research](../reference/rts.md) · [Build plan](../plan.md)

**Design for the first playable version.** Begin with a controllable squad fighting on a live board. Every weapon, spell and lottery action must behave consistently when the camera moves away, several units are selected, a unit is merged mid-attack or the wave expires. The rules below are proposed defaults for our game. Exact SC2 timings and the Arcade map's damage formulas are unverified.

## From click to order

A command records the simulation tick, issuing player, sequence number, snapshot of selected instance IDs, action, optional ability ID, target and queue mode. A target is either a unit ID, a board point, a point and direction, or absent. A later selection change cannot redirect an issued order.

- **Ownership and eligibility.** Validate each recipient in stable ID order. Separate incapable units from unreachable units. Report partial success to the player. A failed request leaves that unit's previous order and queue intact.
- **Replace or append.** An accepted replacement interrupts cancellable work and replaces that unit's queue. Shift appends. Store the original route separately from a temporary combat target. Revalidate a queued target on execution. Skip dead targets and advance immediately. Never recycle an ID during a run.
- **Intent and action.** A defender can be executing Attack-Move, temporarily chasing a target and currently winding up a weapon. Preserve all three facts. The route survives reacquisition. Selection and camera state are never simulation orders.
- **Explicit intent wins.** Focus a legal ordered target even when a closer one appears. Honor Move, Hold, weapon suppression and manual casts before passive acquisition or autocast. A noncombat order never clears an existing weapon cooldown.

## Movement and acquisition

| Intent | May walk to engage? | When contact ends |
| --- | --- | --- |
| Idle after Stop | Within a local leash from the stopping point | Return to the idle anchor or engage another legal target inside the leash. |
| Move or rally | No. A normal weapon stays silent during transit. | Arrive, then execute the next order or idle. |
| Focus attack | Yes, while legal and reachable. A stationary unit can only fire within reach. | Advance on death, invalidation or a failed path. Indicate failure to the player. |
| Attack-Move or Patrol | Yes, within a chase limit from the route. | Resume the saved route. Patrol reverses at the ends. |
| Hold Position | No. Facing and turret changes are allowed. | Pick another in-range target while staying anchored. |
| Follow | Maintain the requested spacing. No independent pursuit. | Rejoin the leader after a pause. If the leader disappears, advance. |
| Cast | Only if the skill permits approaching and the current stance allows it. | Resume the interrupted route for an automatic cast or advance the manual queue. |

**Pathing.** Constrain defenders to their legal field and enemies to progress along the loop. Defenders cannot body-block the wave. Give ground units a footprint, movement speed, acceleration, braking distance and turn rate. Flying units can cross ground obstacles but respect the play boundary. For a group destination, generate nearby reachable slots, assign them consistently and separate moving neighbors. Preserve held positions. Replan on a meaningful goal change or a blocked path. If progress stalls, try an alternate reachable slot, then surface a failure instead of jittering forever.

**Acquisition.** At a scan, filter out dead, stored, hidden, friendly or otherwise invalid targets. Test the weapon's ground/air mask, detection rules and target tags. An optional visibility or obstruction rule can veto a shot. Derive range from board distance less the two collision radii, clamped at zero. Distinguish detection range, automatic search radius, allowed chase distance and minimum/maximum firing distance. A large scan radius cannot increase firing range.

Keep a valid target until it leaves the permitted engagement, pursuit becomes unnecessary under the automatic targeting rule below, or a stronger explicit order arrives. For automatic choices, filter to eligible candidates first. Hold only considers targets in firing range. Prefer the highest configured threat, then shortest distance, then lowest stable ID. Track the best candidate in one pass. If a target is too close for a weapon, choose another eligible weapon or target. Do not chase an enemy indefinitely around the circuit.

### Avoid wasted attacks

**A dead enemy cannot receive another targeted shot, even within the same tick.** The simulation marks death as soon as health reaches zero. Remove the target from eligibility immediately, even if its spatial entry, model or death animation remains until cleanup. Validate the live instance ID and wave at acquisition, at the start of windup, just before each release and on impact. Validate every bounce, burst round, splash victim and damage tick as well.

- **Before release**, cancel an invalid target without spending ammo, energy, a charge, a new cooldown or a random roll. Spawn no projectile, muzzle flash or sound. Keep any cooldown already earned from a prior shot. Automatic fire can acquire another legal target immediately, respecting turning and windup. Focus orders advance to the next queued command or idle. Hold never walks to get a replacement.
- **After release**, keep the cost and cooldown. A tracking missile whose target dies expires without damage, a second kill or a change of target. A point or directional attack still affects other valid enemies along its original path or at its destination. A previously paid channel stops future target-dependent ticks.
- **For enemies still alive**, use the [incoming damage rule](../performance.md#incoming-damage) to reduce redundant automatic volleys. An explicit focus order wins while its target lives. A prediction can never declare a kill, grant rewards or change the wave's live count.

## Attack timing

**Acquire → approach → turn → wind up → release → recover.** At windup start verify range, facing arc, line of sight where enabled, target type and readiness. At release check again. By default movement or interruption before release cancels the pending shot. A mobile-fire weapon can explicitly allow movement. A turret can aim independently of its hull.

At release, assign an attack ID, record the source unit, owner, wave, offense and effect parameters, and schedule the next allowed shot. Begin travel or resolve the hit immediately. The shooter may move after release without resetting its period. Canceling recovery animation must never grant another shot. No projectile depends on its shooter remaining in the scene.

**Timing fixture.** Suppose windup is two ticks and the interval between releases is eight. An attack starting on tick 10 releases on tick 12. With uninterrupted contact, the next windup may start on tick 18 and release on tick 20. A command to move on tick 11 prevents the first shot. A move on tick 13 keeps that shot and preserves the tick-20 limit. Attack speed changes the interval for future shots. Projectile speed controls travel independently.

## Delivery and payload

Delivery determines **when and where** to apply a payload. Payload determines **what happens**. Author each separately so the same slow can come from a projectile or a ground field.

| Delivery | First-version behavior | Failure or movement case |
| --- | --- | --- |
| Melee | Apply at the contact frame after windup and a reach check. | A lost target cancels contact. A lunge needs an explicit movement effect. |
| Hitscan | Resolve against the valid target on the release tick. A flash, beam or tracer illustrates the shot. | A later dodge cannot undo damage. A long tracer does not delay it. |
| Tracking projectile | Launch from a recorded origin. Advance toward a unit at finite speed. Impact at most once, respect lifetime and check eligibility again. | Follow a moving target beyond the original firing range. Expire if it dies or becomes invalid. No silent retarget. |
| Point projectile | Lock the impact point at release. Resolve an area query there on arrival. | A target can walk out and another can enter. A dead original target does not erase the landing. |
| Directional projectile | Travel along the chosen vector. Test the swept segment each step and order intersections by distance then ID. | Stop at the first valid collision unless piercing is configured. Record past hits to avoid repeated damage. |
| Sustained beam or channel | Resolve at declared tick intervals while the source, link and cost remain valid. | An interruption cancels future ticks. A cosmetic beam on a hitscan weapon has no periodic effect. |

Each weapon specifies range, allowed targets, motion policy, firing arc, windup, period, burst pattern, delivery and payload. Model a burst as separate hit events with explicit offsets. Unreleased rounds in an interrupted burst are canceled by default. Distinct weapons can have separate cooldowns or a shared cooldown group.

**Damage example.** A basic hit adds applicable tag bonuses, applies its snapshotted offensive modifiers and a seeded critical roll, then reads current defensive modifiers at impact. Apply shield mitigation and consume shields first. Apply armor once to positive overflow reaching health. Clamp losses to available pools. For an ordinary unshielded test enemy with 3 armor, two hits of 5 deal 4 total while one hit of 10 deals 7. These fixtures use a zero minimum. Specify minimum damage, resistances, bypass flags and rounding in the rules version before tuning them. Never let negative damage heal by accident.

**Area and secondary effects.** Define radius, falloff, team filter, maximum hits and whether the primary victim is included. A unit in the splash center receives one hit unless a second hit is intentional. Limit chain bounces, exclude prior victims and prevent recursive secondary triggers by default. Slows, damage over time, stuns, shields, heals and auras each specify duration, tick interval, stack or refresh rules, and removal conditions. Recompute derived stats from active sources on removal.

## Abilities and energy

- **Input.** Support passive, toggle, instant, unit-target, point/area, directional and channeled actions. A cast without a target can launch a delayed effect. A unit-target cast can resolve immediately. The [command card](controls.md#command-card-casting-and-cancellation) must show which input is expected.
- **Caster choice.** For a single-caster ability, prefer an eligible ready caster already in range, then shortest legal approach, then lowest ID. Assign one caster per input. Distinguish group stances that apply to every eligible member. An order records its caster so tabbing or switching groups cannot move the cost.
- **Validation.** At issue and again at execution check phase, ownership, target, range, stance, silence or stun, energy, charges and cooldown. An out-of-range mobile caster can approach a valid target. An anchored caster refuses with a range hint. Invalid placement keeps the preview for correction.
- **Commit.** Spend resources, consume a charge, start cooldown and create the effect together at release. Queueing or previewing spends nothing. Revalidate shared pools in order. A paid channel retains its initial cost on interruption. Charge subsequent ticks only when they occur.
- **Automatic use.** Give each ability an on/off state, trigger, target preference and minimum resource reserve. Auto-use follows the same validators and cannot cancel manual work. A manual cast remains possible while auto-use is off.
- **Map powers.** A home power uses its own shared energy pool. Unit spells use their instance's energy or charges. Keep separate amounts for energy regeneration, kills granting energy, spell potency, cooldown rate and time between damage ticks.

## Tick order and lottery interactions

1. Read commands for this tick in sequence. Apply valid roster changes, spawns, status expiry and scheduled resource changes. A unit removed now cannot begin or finish an unreleased attack.
2. Advance movement and existing projectiles. Resolve impacts due now, ongoing damage and channel ticks in stable event order before new releases. On lethal damage, mark death immediately, invalidate pending targeting and credit the death once. Queue visual cleanup separately.
3. Process acquisition, facing, pursuit decisions, casts and ready releases in stable order. Use command sequence for competing manual requests, then stable unit and weapon IDs for automatic fire. Revalidate each target against the latest state. Apply direct hits and their immediate effects before the next release can commit. Record traveling shots at launch. Their first movement is next tick. Use the same death and reward handling as step 2. Never commit an entire volley against a stale snapshot.
4. Resolve the wave deadline after impacts. Count only living enemies. A shot still traveling cannot save a life. Clear old-wave projectiles, pending enemy targets and harmful fields before the next wave. Keep legal friendly orders and groups.
5. Publish results for the HUD, sounds, animation and replay. Keep movement, targeting and damage independent of frame rate and camera visibility.

**Merging during flight.** An attack already released keeps its original damage and player credit if its owner is sold, banked, killed or consumed. The new unit receives neither a free duplicate shot nor the old unit's personal kill credit. Newly granted family research applies on future releases. Recalculate targeting range after a specialty, stance or aura change. Do not use a duplicated rendering object to award a second kill.

## First-version checks

Use headless GDScript fixtures with fixed ticks, inputs and seeds. Run each with the same command log on Windows and Linux. Pair them with [the hands-on controls checks](controls.md#version-one-sign-off).

| ID | Reproduction | Pass condition |
| --- | --- | --- |
| W01 | Send the same squad past a nearby enemy under Move, Attack-Move, Stop and Hold. | Transit, engagement and resumption, free pursuit, and anchored fire differ as specified. |
| W02 | Give a ground-only attacker a nearby air target and two equally distant ground targets. | It consistently picks the same eligible ground target. Explicit legal focus overrides the tie. |
| W03 | Run the tick-10 timing fixture and interrupt on either side of release. | No premature hit or reset. The earliest second release after firing is tick 20. |
| W04 | Fire a lethal hitscan shot and, in a separate run, a missile with three ticks of travel on tick 12. End the wave on tick 14. | Hitscan prevents a leak. The missile does not. With deadline 15 the missile also kills in time. |
| W05 | Move the target sideways after launch, then repeat with it removed. | Tracking follows or expires. A point shot lands at the original point. A fast line shot cannot tunnel through a target. |
| W06 | Explicitly focus two traveling shots on one living enemy. Merge one shooter before impact. | One death, one reward, no stale references and no borrowed kills on the merged result. The redundant missile expires. |
| W07 | Fire two small hits versus one large hit, then repeat with a shield and an area effect. | Per-hit armor matches the fixture, shields absorb first and splash does not double-hit. |
| W08 | Two casters share enough energy for one use. Cancel a preview, queue two uses and interrupt a channel. | One paid cast, explicit failure for the second, no charge on preview and no future ticks after interruption. |
| W09 | Repeat with camera off the fight, different render rates, pause and resume. | Identical combat event sequence, resource totals, final lives and random stream positions. |
| W10 | Two towers are ready against a 5 HP enemy on the same tick. The first hitscan shot deals 5. Repeat with 100 towers. | Exactly one release against that enemy, one damage application and one reward. Other towers retain readiness and can acquire a second target. No extra attack roll, sound or effect. |
| W11 | A missile impact or poison tick kills the target on the tick another tower's windup ends. Keep the corpse visible. | The due hit resolves first. No targeted release at the corpse, no new cost. Queued focus advances. Hold can pick an in-range survivor. |
| W12 | A tracked hit is sufficient to kill before a second automatic shot could land. Supply another equivalent target. Repeat with a faster second weapon, a failed missile and manual focus. | Automatic fire prefers the uncovered target when applicable. A faster lethal shot stays eligible. Invalidated predictions release immediately. Explicit focus remains valid until actual death. |
| W13 | Release a burst and kill its intended victim on the first hit. Repeat with a ground blast already in flight. | Unreleased targeted rounds stop. The ground blast still hits other eligible units once. No duplicate procs or credit for the dead unit. |
