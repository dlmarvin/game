# Solo Lottery Defense research

**Research date 2026-12-30.** This is a study of HanWinneR's StarCraft II Arcade map, also published as *Lottery Defence* and *개인 복권 디펜스*. The principal reference here is the US/EU Classic solo experience. The most recent listings found for those regions showed v23.8, dated December 21. Earlier versions, the Korean branch, and other modes are labeled separately. We did not run a live match.

| If you are working on… | Read |
| --- | --- |
| The SC2 host game's camera, selection, orders, weapons and abilities | [RTS source research, added 2026-12-31](rts.md) |
| The board, timer, enemies, failure, victory, alternative modes | [Run and combat](run.md) |
| Income, interest, ticket purchases, inventory, merging, upgrades | [Economy and units](economy-and-units.md) |
| Experience, spendable points, specialties, titles, equipment | [Progression](progression.md) |
| Unresolved formulas, conflicting values or a future playthrough | [Verification log](../verification.md) |
| Our game, decisions, milestones and acceptance criteria | [Build plan](../plan.md) · [Required controls](../rts/controls.md) · [Combat design](../rts/combat.md) |

## The loop in one example

A player buys several inexpensive tickets. Two results could form a stronger defender, but one is also needed for a long recipe. Spending on more tickets might complete it. Saving might earn interest. Buying gas would improve the defenders already covering the track. The round clock makes that choice matter. Surviving earns progress toward upgrades that change the next opening. The interesting question is **when to commit to a build with incomplete information**.

That is a synthesis of [early play](https://www.scribd.com/doc/265684974/Lottery-Defence-Secrets-Shortened), [Player discussion](https://www.reddit.com/r/starcraft2/comments/zom1vi/) and [2017 US bank and co-op notes](https://sc2arcade.com/map/1/221545/reviews?after=bTEwOjBlOWYxMDgxZDA4YTk3NTE6MTUxNDAwOTI0MTAwMDoxOjQyNTY2NQ). It illustrates the decision, without asserting a universal opening or guaranteed roll.

## How to weigh the evidence

- **Published** means the map listing, patch text or creator directly describes the feature. The listing summarizes rules and changes. Absence from the summary proves little.
- **Reported** covers community guides, calculations and observations. Dates and region matter. A sample distribution describes only its tested setup.
- **Historical** identifies an older behavior or balance example. Rules can coexist in different versions or modes.
- **Open** means we lack a defensible current answer. Each important gap has an ID in the [verification log](../verification.md).

Keep these notes as evidence. Our own design, numbers, visual identity and tests belong in [the plan](../plan.md). No SC2 scripts, extracted game data, assets or complete recipe catalog are necessary.

## Source register

The [RTS reference](rts.md) cites Blizzard's player guides, patch notes and editor references separately. Distinguish a general SC2 capability from a rule observed in a particular Arcade map.

Links also appear next to the claims they support. The SC2 Arcade pages are community mirrors of map metadata. Where only a search extract was available, the entry below limits the claim accordingly.

| Sources | Scope and limitations |
| --- | --- |
| [US map listing](https://sc2arcade.com/map/1/221545) · [EU listing and patch notes](https://sc2arcade.com/map/2/153394) | Map description, win condition, lobby variants and developer patch notes through 23.8. The US and EU listings describe the same core rules. |
| [Korean map listing](https://sc2arcade.com/map/3/74968) · [HanWinneR’s EU/US rewards](https://sc2sld.blogspot.com/2019/02/lottery-defence-donation-euus.html) · [Korean rewards](https://sc2sld.blogspot.com/2018/06/lottery-defense-donation.html) | Regional differences and examples of external bonuses. A supported account can distort starting resources, specialty budgets and XP. |
| [2013 EU analysis](https://maniahero.com/2013/10/20/%E3%80%8A%E6%98%9F%E9%99%85%E4%BA%89%E9%9C%B82%E3%80%8Blottery-defense%EF%BC%88%E5%BD%A9%E7%A5%A8%E5%A1%94%E9%98%B2%EF%BC%89/) · [2014 Arcade coverage](https://news.17173.com/content/2014-03-17/20140317120150311.shtml) | Early ticket bands, rank, loop geometry and combining. Chinese-language historical coverage. The latter corroborates period mechanics under a localized name. |
| [Older Korean reference](https://tcatmon.com/wiki/%EA%B0%9C%EC%9D%B8%EB%B3%B5%EA%B6%8C%EB%94%94%ED%8E%9C%EC%8A%A4) · [Korean community reference](https://www.namu.moe/w/%EA%B0%9C%EC%9D%B8%20%EB%B3%B5%EA%B6%8C%20%EB%94%94%ED%8E%9C%EC%8A%A4) | Korean-language guides. See the difficulty, resource, mode, stat, title, SP, rune, commands and major-patch sections. They mix dates, and some tables disagree even within one page. |
| [Texos specialty calculator](https://lotterydefence.eu/index.php?load=specialty) · [Texos rank observations](https://docs.google.com/spreadsheets/d/1RQHc-1SfR2JWwryXEnk9xYe6TNe78RQnEcdnKs8IKjM/edit) | Calculator identifies itself as v19.x, updated August 2023. The linked rank sheet has trial counts and configurations. These are player tools. |
| [Legacy strategy guide](https://www.scribd.com/doc/265684974/Lottery-Defence-Secrets-Shortened) · [Community combination table](https://www.scribd.com/document/1061529995/SC2-Lottery-Defense-Hidden-Units-List) · [Version 10.5 table](https://bunnybox.net/LotteryDefence/units.html) · [2019 co-op guide description](https://www.youtube.com/watch?v=2FWMRVNm6io) | Examples of ingredients and rank, state and kill requirements. Only the indexed extract for 10.5 and the video description were used. Recipe names and thresholds vary. |
| [2017 Korean opening guide](https://makeandtakeyourlife.blogspot.com/2017/03/blog-post.html) · [Player discussion](https://www.reddit.com/r/starcraft2/comments/zom1vi/) | Strategies and pain points from actual players. The 2017 post mentions a four-cost draw. The later thread mentions upgrading the lottery, targeted class spending and team buffs. |
| [2017 US bank and co-op notes](https://sc2arcade.com/map/1/221545/reviews?after=bTEwOjBlOWYxMDgxZDA4YTk3NTE6MTUxNDAwOTI0MTAwMDoxOjQyNTY2NQ) · [US player reports](https://sc2arcade.com/map/1/221545/reviews) · [Early US feedback](https://sc2arcade.com/map/1/221545/reviews/page/1) | Player reports, including Pocket and cahoots in 2017. Useful for controls, UI failures, long rounds and friction. Review pages can move when sorted or paginated. |

When adding evidence, capture the region, build, mode, account bonuses and observation date. Keep an older claim if it explains a discrepancy. Link the new evidence and close the corresponding question only for that configuration.
