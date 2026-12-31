# Run and combat

[Reference index](README.md) · [Economy and units](economy-and-units.md) · [Progression](progression.md)

## The finish line

**Published.** Players draw defenders, eliminate timed waves around a base and improve attack with gas. The standard clear is round 40, followed by endless play. Normal is listed at 1× speed and XP. Faster trades 1.3× speed for 0.8× XP. Both lobbies allow up to three players. Tower of Challenge has one open slot. Lobby speed, in-game difficulty and the number of players are separate choices. [US map listing](https://sc2arcade.com/map/1/221545) · [EU listing and patch notes](https://sc2arcade.com/map/2/153394)

**Reported Classic flow.** This timeline combines the [2013 EU analysis](https://maniahero.com/2013/10/20/%E3%80%8A%E6%98%9F%E9%99%85%E4%BA%89%E9%9C%B82%E3%80%8Blottery-defense%EF%BC%88%E5%BD%A9%E7%A5%A8%E5%A1%94%E9%98%B2%EF%BC%89/), [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) and [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) (game systems, Classic and endless sections). Treat its detailed timings as historical until measured.

| Phase | Behavior | Why it matters |
| --- | --- | --- |
| Prepare | Choose rules, difficulty and optional modifiers. Account perks affect the opening. Spend or bank resources and position defenders. | Comparing two starts requires matching profiles. |
| Spawn | Groups of five enter a circuit. One guide gives 30 regular enemies per round through round 40. | An empty track between groups can still have pending spawns. |
| Fight | Enemies keep circulating. Range, speed, coverage and which targets survive each pass affect the result. Defenders can move. | A completed lap is not itself a leak. Repositioning has value after a draw. |
| End early | Eliminating the entire scheduled wave can shorten the wait. One account reports a reduction to three seconds if at least twelve remain. | Fast clears improve pace. They can also cut short a management window. |
| Time expires | In early Classic, each surviving normal enemy costs one life. Losing all lives ends the attempt. | A partial clear is survivable. Weakness can compound through lost kill income. |
| Settle and rest | Award round progress and provide a preparation interval. Rest duration changes with depth. | Distinguish observed results from the still-open order of XP, interest, death and reward processing. |
| Clear and continue | A recorded clear survives a later endless defeat or departure according to guides. | Clear count, end reason and best round are different records. |

**Open R1–R2.** Confirm starting lives, exact timers, simultaneous final hit and timeout, whether survivors disappear on settlement, and the final-wave reward on a fatal timeout. See [verification](../verification.md).

## Combat decisions

See [the host game's controls and combat systems](rts.md) for movement orders, camera behavior, target choice, weapon delivery and ability use. For our own version, the [control checklist](../rts/controls.md) and [combat tests](../rts/combat.md) specify how these interact with timed waves.

- **Coverage.** The early description includes movable ground and flying defenders, splash attacks, variable attack rates and enemy regeneration, armor and shields. A concentrated group can repeatedly hit the same enemies as they loop. A spread formation can cover the time between passes. Large slow hits and rapid fire respond differently to mitigation and regeneration. [2013 EU analysis](https://maniahero.com/2013/10/20/%E3%80%8A%E6%98%9F%E9%99%85%E4%BA%89%E9%9C%B82%E3%80%8Blottery-defense%EF%BC%88%E5%BD%A9%E7%A5%A8%E5%A1%94%E9%98%B2%EF%BC%89/) · [Early US feedback](https://sc2arcade.com/map/1/221545/reviews/page/1)
- **Scaling.** Historical unit tables track damage, attack interval, hit count, range and reroll cost separately. Later tools distinguish base attack, attack speed, skill power, crit chance, crit damage, repeated crits, secondary targets, armor reduction, unit acceleration and final damage. Acceleration can affect more than attack cadence. The public data do not establish a current evaluation order, crit overflow rule or rounding model. [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Texos specialty calculator](https://lotterydefence.eu/index.php?load=specialty)
- **Emergency intervention.** Historical guides describe a capped, kill-fed energy pool at the lottery building. Powers trade charges and cooldown time for effects such as slowing a wave, boosting allies, grouping targets or damaging a percentage of health. Spell power can affect magnitude or duration. One historical schedule charges 400, 800 and 1,200 energy. A player may hold a charge for a bad draw. [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4)
- **Difficulty.** The Korean tables vary incoming damage to enemies, movement, enemy buffs, score and rewards. Selectable modifiers can randomize spawn positions, compress time, suppress bonus events or impose a single life. These interact with progression. A single-life rule can override bonus lives. [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) · [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4)

## Interruptions to the normal rhythm

**Historical or regional.** These are distinct triggers. The old ten-round boss mission appears in the 3.0 history, and the 4.0 history records its removal. A design based on a current Classic run should not assume a recurring boss. [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4), major patches.

| Trigger | Reported effect | Evidence |
| --- | --- | --- |
| Rounds ending in 3 or 7 starting at 7 | Bet gas on one of four racers. Finishing order changes payout. The stake cap rises. Guides disagree on first place. | [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) |
| Certain multiples of ten | A free card can add a unit. Card rewards and clear roulette occupy different milestones. Perks can affect quality or quantity. | [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean rewards](https://sc2sld.blogspot.com/2018/06/lottery-defense-donation.html) |
| Occasionally after regular spawning | A fleeting golden target offers a bonus. Its escape is described as harmless to lives. Rewards may include resources, XP or energy capacity. | [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) |
| Beyond the clear | Faster or denser waves, added defenses and later revivals increase pressure. Optional Torment trades player power for rewards. v23.2 explicitly raised the solo Hall of Fame Torment ceiling to 13. | [EU listing and patch notes](https://sc2arcade.com/map/2/153394) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) |

## Related modes and collaboration inside the map

| Mode | What changes |
| --- | --- |
| Solo Classic | Each player manages their own defense. Community reports describe late activation of team buffs even in solo lobbies. Texos cites round 11. [Player discussion](https://www.reddit.com/r/starcraft2/comments/zom1vi/) · [Texos specialty calculator](https://lotterydefence.eu/index.php?load=specialty) |
| Co-op | Players coordinate where to concentrate upgraded units, send ingredients to each other and divide spending between draws and upgrades. Historic advice mentions four players. The newer US listing caps lobbies at three. A carry role called Bus Driver receives a doubled XP5 bonus per v23.2. [2017 US bank and co-op notes](https://sc2arcade.com/map/1/221545/reviews?after=bTEwOjBlOWYxMDgxZDA4YTk3NTE6MTUxNDAwOTI0MTAwMDoxOjQyNTY2NQ) · [US map listing](https://sc2arcade.com/map/1/221545) · [EU listing and patch notes](https://sc2arcade.com/map/2/153394) |
| Eternal | Historical solo variant with individual spawns, continuous pressure, no regular rests, and a round-45 clear. Excess enemies periodically drain lives instead of settling each wave individually. No standard race or card cycle. [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) |
| Tower of Challenge and Rush | The published tower is a distinct lobby option. Korean guides describe forced modifiers and reward milestones for the tower and a compressed Eternal variant for Rush. Availability varies by region. [US map listing](https://sc2arcade.com/map/1/221545) · [Korean map listing](https://sc2arcade.com/map/3/74968) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) |

## Risks worth testing in our own design

Players describe multi-hour runs, late slowdowns, opaque controls, poor early rolls and pressure to grind. These are qualitative reports, with no estimate of prevalence. [US player reports](https://sc2arcade.com/map/1/221545/reviews) · [Early US feedback](https://sc2arcade.com/map/1/221545/reviews/page/1) · [Player discussion](https://www.reddit.com/r/starcraft2/comments/zom1vi/)

Test early whether a novice can explain a loss, whether a weak opening leaves a recovery decision, and whether a dense wave remains legible at normal speed. Track the number of enemies, active attacks, secondary hits, visual effects and time spent per simulation step independently. Two developers working together says nothing about whether the game should require two players.
