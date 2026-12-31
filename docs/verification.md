# Reference verification log

[Research index](reference/README.md) · [Build plan](plan.md)

The web research identified these gaps. **No live SC2 playthrough has been measured for this project.** Findings here improve the reference. The team can choose original rules even if a reference detail remains unknown.

## Highest-value first session

Use a normal-speed solo Classic game without optional modifiers if available. Prefer a fresh profile or record every starting modifier. Capture one opening through the first five settlements, one legal merge, one gas upgrade, one specialty purchase and the start of a second match. A separate developed profile can expose gated features. Avoid changing, deleting or distributing anyone's save.

| ID | Question | Minimum evidence |
| --- | --- | --- |
| P1 | How does XP become SP? | Note total XP, SP available, allocated cost and other grants before and after rounds 1, 4 and 5. Record before and after spending, restart and compare. Identify any periodic or bonus grant. Separate a changed XP total from a changed SP balance. |
| P2 | How are specialties bought and retained? | Record title, locked reason, first three prices, listed effect, rank limit, refund preview and save timing. Observe an existing defender, a new defender and the next opening. Check whether a start grant applies retroactively. |
| T1 | Which unit and gas tickets exist? | For each visible button record name, currency, price, pool, printed odds, cooldown, round gate and research fee. Repeat just before and after unlocking. Separate ordinary Jackpot use count from Hidden purchase count. |
| M1 | How does an ordinary merge work? | Test two identical defenders, two different units of one tier, and a listed mixed recipe. Record eligibility, form, which instances disappear, output count, location, rank and inherited stats. Include an ineligible attempt. |
| E1 | What generates income? | Record kills immediately before and after each payment, round, liquid balance, gas, kill perks and event bonuses. Compare a round transition and a kill-rate transition. |
| R1 | What ends the wave? | Record actual clock, life total, spawn interval, counts, empty gaps and last spawn. Compare early clear with one survivor, several survivors and a fatal timeout. Include one enemy completing a lap. |

## Second pass

| ID | Question | Minimum evidence |
| --- | --- | --- |
| E2 | How do interest, withdrawals and selling settle? | Compare matched rounds holding a known amount versus depositing it. Log deposit and withdrawal fees, interest display, payout, fractional sales and whether interest applies before or after income. |
| M2 | What does storage change? | Compare the same grade before deposit and after withdrawal. Test ordinary versus automatic routing, protected copies, full inventory, a disabled auto-store slot, transfers and a locked period. |
| M3 | Which instance qualifies? | Use a recipe with a threshold and two copies on opposite sides of it. Check transformed, banked and fielded inputs. Compare overlapping recipes and auto-merge. |
| U1 | What upgrades affect damage? | Hold enemy defenses, rank, XP, range and family constant. Change one factor at a time. Measure damage per hit, hit count, cooldown and speed on both an existing and new unit. Log enhancement failures separately from Limit Break. |
| R2 | What counts as a clear? | Compare the last regular settlement, a completed clear followed by an endless loss, and leaving after a clear. Check retained XP, rewards, stars, grade and best round on re-entry. |
| A1 | Which bonuses carry to the next game? | Compare title selection, rune replacement, slot effects, jewel inventory, SP Bank, special energy and permanent versus temporary SP with the same profile. |
| C1 | Which rules are shared? | If exploring co-op later, compare two solo boards with a shared run. Check personal versus team kills, sends, drops, first versus later player slots, buff activation and departures. |

## Record one change per row

Copy this block into a dated note in `docs/reference/observations/` when there is actual evidence. Use profile labels rather than account identifiers. Record displayed probabilities separately from measured outcomes.

```text
Question ID / date / observer
Region / map ID / version / mode / difficulty / speed / optional rules
Profile label / title / specialties / gear / party size / temporary bonuses
Round / clock / action / expected outcome / observed outcome
Before and after: lives, kills, minerals, bank, gas, XP, available SP, spent SP
Unit IDs, tier, form, rank, upgrade, location, recipe and result if applicable
Source or time in recording / sample size / remaining uncertainty
```

For random draws keep a row per attempt, including poor outcomes. Group by the same ticket, version, upgrades and bonuses. Track purchases, awarded units and rank resets with different denominators. A double award is one purchase. Never infer that an unseen outcome is impossible from a short sample.

Keep proposals in [the plan](plan.md). When a question is resolved, link the dated observation from the relevant research section and preserve conflicting historical evidence with its original context.
