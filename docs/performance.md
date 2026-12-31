# Performance on difficult waves

[Build plan](plan.md) · [Combat and targeting](rts/combat.md) · [RTS controls](rts/controls.md)

**Decision recorded 2026-12-31. Version one requires at least 240 FPS during gameplay, including the hardest supported waves.** Measure from the first playable board on Windows and Linux. An optimization must preserve hit timing, orders, rewards and the outcome of a recorded run unless the team explicitly changes a gameplay rule.

The project owner reports seeing roughly 1 FPS on high-end hardware in difficult runs of the original map. [Other players also describe late-game slowdown](reference/run.md#risks-worth-testing-in-our-own-design). Expensive damage calculations are one hypothesis. We have no profile of the original map that establishes the cause. Measure the number of hits, the work per hit and the rest of the frame independently.

## What to measure

**Frame budget = 1,000 / 240 ms ≈ 4.17 ms.** Compare against the unrounded value. A single 5 ms gameplay frame corresponds to 200 FPS and fails the minimum even if the average is 400 FPS. Averages and percentiles help diagnose problems. Only the slowest frame determines whether a measured run meets the floor.

The hardware and resolution targets remain open. Use each developer's machine at 1080p as a provisional baseline and record the actual configuration. Test the agreed minimum hardware and all supported settings before claiming release performance. Keep the 240 FPS requirement fixed when choosing that hardware.

| Measure | Acceptance on each supported configuration |
| --- | --- |
| Rendered release build | Zero gameplay frame intervals above 1/240 second in every run. Capture the slowest frame and each miss, including spawns, large merges, wave settlement, saves and heavy combat. |
| Simulation and rendering | Include all simulation steps in that frame's budget. Measure CPU and GPU time separately and check actual frame intervals. As a provisional engineering target, keep typical frames under 3.33 ms to leave headroom. |
| Game speed and controls | Match elapsed active time within 1% over a minute at 1×. No growing tick backlog, dropped orders or stuck input. Show click acknowledgement by the next rendered frame. |
| Long runs | At equivalent wave boundaries, active projectiles, effects, targets and queued events return to expected counts. Memory stabilizes after warm-up. Explain any sustained growth. |
| Correctness | Zero post-death targeted releases, duplicate kill credits or stale target IDs used for damage. Test [W01–W13](rts/combat.md#first-version-checks) on both platforms. |

Track time and simulation progress together. [Godot limits physics steps per rendered frame](https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-property-max-physics-steps-per-frame). A game can appear to run slowly while the simulation falls behind. Never conceal an overload by dropping gameplay ticks, skipping enemies, changing attack rates, or disabling RTS controls.

**Separate the clocks.** Sample input, update the camera and draw interpolated positions every rendered frame. Run authoritative movement, target acquisition, cooldowns and impacts on fixed simulation ticks. Choose the tick rate by testing control latency, collision and timing precision. Raising the render rate must never multiply combat work per simulated second. Replay the same tick-indexed commands at varied rendering rates to verify this.

## Where to save work

| System | Starting approach | Counters to inspect |
| --- | --- | --- |
| Targeting | Keep living enemies in a spatial grid or track segments. Query nearby cells, filter by legal range and keep the best candidate in one pass. Cache a valid target. Wake idle defenders on relevant changes, including enemies entering range. | Searches, candidates examined, reacquisitions, releases rejected before firing |
| Damage | Recompute derived stats when an upgrade, aura, stack or stance changes. Share family bonuses. Snapshot offense at release and read current defense at impact. Keep the common hit path small, with no tooltip formatting or full modifier scans. | Hits per tick, time per hit, modifier rebuilds, cache invalidations |
| Secondary effects | Schedule due pulses and expirations. Bound chain depth, bounces and trigger fan-out by authored rules. Suppress recursive self-triggering. End processing immediately for a dead victim. | Primary hits, secondary hits per primary, peak pending events, maximum chain depth |
| Movement | Advance wave enemies by distance along the shared loop. Replan defenders on changed destinations or blockage. Limit separation checks to nearby neighbors. | Path requests, neighbor checks, stalled units |
| Projectiles and visuals | Store active shots compactly, reuse buffers and expire invalid trackers promptly. Batch repeated shapes if rendering is costly. Combine overlapping damage labels and limit decorative particles while retaining cues for impacts and targeting. | Active shots, allocations, draw calls, labels and presentation time |
| UI and saves | Refresh changed values. Keep recipe indexes by unit type. Do not rebuild the shop, scan every recipe, write saves or log strings on every hit. Measure settlement and save spikes separately. | UI rebuilds, recipe checks, save duration, peak frame time |

Keep an easy-to-read reference damage calculation for tests. Compare any faster version against it for armor, shields, criticals, volleys, regeneration and mid-flight upgrades. Do not combine separate hits into one damage amount if mitigation, procs or kill credit would change. Test extreme legitimate upgrade stacks for overflow, non-finite values and attack intervals rounded to zero. Represent multiple legitimate hits per tick explicitly.

For example, 200 towers checking 1,000 enemies every tick at 60 ticks per second means **12 million candidate checks per second** before computing damage. This is a hypothetical full scan. Track the candidate count even if changing the damage formula seems like the obvious fix. Test clustered waves as well as spread-out enemies, since a single crowded cell can still be expensive.

## Incoming damage

The [dead-target rule](rts/combat.md#avoid-wasted-attacks) is mandatory. For living enemies, use this conservative preference for automatic fire.

1. On launch, record a targeted projectile's attack ID, victim ID, wave, estimated arrival and conservative damage after known mitigation. Store pending hits per victim. Group them by expected impact tick and reuse totals across attackers. Measure prediction cost under concentrated fire. Never search every projectile for each tower.
2. Count only reliable hits expected to arrive no later than the candidate shot and by the wave deadline. Exclude uncertain area hits, potential criticals and uncommitted windups. If healing, shielding, motion or changing defenses make the estimate unreliable, allow normal targeting.
3. If pending hits cover the victim's remaining health and shields, prefer another eligible enemy of equal or higher threat. Compare health and expected damage on the same basis, applying mitigation only once per applicable hit. Preserve explicit focus orders. With no reliable alternative, keep the current target eligible.
4. Remove the entry on impact, expiry, cancellation, target loss or wave cleanup. Invalidate estimates when relevant defenses or arrival times change. Merging a shooter leaves its released shots intact. Keep prediction separate from actual health, death, rewards and random rolls.

**Example.** Two unarmored enemies each have 8 HP. A tracking shot worth 10 is due on enemy A at tick 20. Another automatic shot would arrive at tick 24. Prefer B if both have the same priority. A hitscan shot at tick 18 could still finish A sooner. Once A actually dies, every later targeted release must reject it. A ground blast already on its way still resolves at its original point.

## Repeatable stress tests

Build the first fixtures with M1 using typed GDScript, fixed seeds and recorded commands. Generate the load directly so testing a late wave takes seconds to start. The counts below are proposed probes. Replace the release workload with measured peak content as balance settles. Keep an overload probe above that peak.

| ID | Scenario | What it isolates |
| --- | --- | --- |
| PERF1 | Step from 25 defenders and 100 enemies to 100 and 500, then 200 and 1,000. Repeat clustered at one bend and distributed around the loop. | Target-search growth, movement and crowded areas |
| PERF2 | Replay a fixed stream of identical hit inputs with plain damage, then the full modifier stack. Separately vary attack speed, splash, chains and simultaneous status ticks. | Cost per calculation versus multiplication of events |
| PERF3 | Synchronize 100 attackers on fragile targets. Mix hitscan, delayed shots, bursts, manual focus and a last-tick kill. | Wasted launches, unnecessary work after death and duplicate rewards |
| PERF4 | Replay the same fight headless, then rendered with and without decorative effects. Pan, zoom, box-select, queue orders, merge, shop and issue minimap orders during peak combat. | Simulation, rendering, UI, input response and roster churn |
| PERF5 | Repeat the busiest wave and settlements for 30 minutes. Retry the run and compare equivalent start states. Test faster game speeds separately if enabled. | Memory growth, stale events, save spikes and simulation drift |

### How to investigate a slowdown

- Use [Godot's profiler](https://docs.godotengine.org/en/stable/tutorials/scripting/debug/the_profiler.html) to locate spikes. Time simulation phases with [monotonic microsecond counters](https://docs.godotengine.org/en/stable/classes/class_time.html#class-time-method-get-ticks-usec). Aggregate counts per tick and sample periodically. Avoid per-hit logging during timing runs.
- For throughput tests, use a standalone release build with VSync and frame caps disabled. Measure consecutive presented frame intervals and flag missed deadlines. Verify display pacing separately on a 240 Hz or faster display. Headless timing and editor FPS cannot certify rendered performance.
- Warm up the benchmark harness for 15 seconds, capture at least 60 seconds per scenario and repeat three times on the same machine. Also capture a cold first wave to catch first-use stalls. Keep all active gameplay frames, including outliers. Compare matching seeds, commands, settings and build types. Treat shared CI timing as diagnostic. Gate CI on deterministic outcomes, event counts and safety checks.
- Change one variable at a time. If headless time rises, compare acquisition, movement, hit count and damage cost. If only the rendered run struggles, profile UI, effects and draw calls. For repeated geometry, evaluate [Godot MultiMesh](https://docs.godotengine.org/en/stable/tutorials/performance/using_multimesh.html) with spatial batches so off-screen groups can be culled.
- For each optimization, compare the same run before and after. Verify the command outcomes, combat event order, remaining lives, kill credit, wallet, XP and random stream positions. Record a regression and its cause before expanding wave density further.

### Result template

```text
Commit / Godot build / OS / CPU / GPU / RAM / renderer / resolution / VSync
Fixture / seed / command log / game speed / counts / duration / repetitions
Frame ms p50, p95, p99, max / minimum FPS / frames over 1/240 s / pass or fail
CPU and GPU frame times / tick rate and tick ms / elapsed simulation vs wall time
Candidate checks / primary and secondary hits / damage time / active projectiles
Post-death releases / duplicate rewards / peak and post-wave memory / input observations
Before and after / changed variable / outcome comparison / largest measured cost
```

**Measurement status**

Planning only. The project import check cannot measure gameplay. Add the fixtures with the first simulation and attach baseline results to the implementation PR.
