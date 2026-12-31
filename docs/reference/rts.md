# What StarCraft II supplies to an Arcade map

[Research index](README.md) · [Version one controls](../rts/controls.md) · [Combat design](../rts/combat.md)

**Researched 2026-12-31.** A map guide can explain buying and merging without explaining how to select, move or fire a unit. Those interactions already exist in the host game. In Godot they require explicit design and tests. The sources below establish general SC2 behavior and editor capabilities. A map author can restrict a camera, change a command card, replace an attack or alter the meaning of a shortcut. The exact settings in Solo Lottery Defense remain [open to observation](../verification.md#rts-observations).

## Direct control

| Player expectation | Evidence |
| --- | --- |
| Single selection, drag selection, Shift membership edits, visible units of one type via Ctrl or double-click, and forward/backward subgroup cycling. A mixed selection still has a particular subgroup's abilities on display. | Blizzard's [Simplified Controls](https://news.blizzard.com/en-us/article/6640645/game-guide-simplified-controls) and [Special Control](https://news.blizzard.com/en-us/article/4552955/game-guide-special-control) |
| Unit icons in the selection panel can narrow the current selection by type or remove a type. The distinction matters if matching units also exist off camera. | [Selection panel demonstration, description](https://www.youtube.com/watch?v=B2rhHYT8i4E) |
| Ten numbered groups support assignment, editing, recall and double-tap centering. A later patch added exclusive assignment. There is also a separate army selection command. | [Special Control](https://news.blizzard.com/en-us/article/4552955/game-guide-special-control), [3.0 patch notes](https://news.blizzard.com/en-gb/article/19913940/heart-of-the-swarm-3-0-patch-notes) and [2.0.7 notes](https://news.blizzard.com/en-gb/article/10029551/starcraft-ii-heart-of-the-swarm-patch-2-0-7-notes) |
| A ground move passes threats. Attacking a point allows engagements en route. Attacking a unit commits to that target. Stop returns control to normal acquisition. Hold prevents pursuit. Patrol resumes after combat. Right-click and explicit commands coexist. | Blizzard's [Basic Unit Controls](https://news.blizzard.com/en-us/article/4552956/game-guide-basic-unit-controls) |
| Shift builds waypoints and sequences of targets. Focus fire can waste time if the group cannot reach a firing position. Movement between shots supports kiting. Eligible abilities can toggle automatic use. | [Unit Control](https://news.blizzard.com/en-us/article/4552957/game-guide-unit-control), [Special Control](https://news.blizzard.com/en-us/article/4552955/game-guide-special-control) and [Simplified Controls](https://news.blizzard.com/en-us/article/6640645/game-guide-simplified-controls) |

## Looking around and giving feedback

- **Camera.** Blizzard describes middle-button scrolling, arrows, bookmarks, cycling bases and recent alerts. Wheel or page keys change zoom. Insert and Delete temporarily turn the view. Players also use edge scrolling and extra location bindings. [Camera controls](https://news.blizzard.com/en-us/article/6640645/game-guide-simplified-controls) · [Zoom and rotation](https://news.blizzard.com/en-us/article/4552955/game-guide-special-control) · [Dignitas camera guide](https://dignitas.gg/articles/Using-Camera-Hotkeys-in-SC2)
- **Minimap.** Players can jump the view or issue orders at a distant location. It also supports terrain and color options, signals and an advanced ping gesture. [SC2 FAQ, minimap section](https://dogecandy.com/walkthroughs/starcraft-2-faq/) · [Minimap controls](https://liquipedia.net/starcraft2/Minimap) · [Blizzard's advanced ping explanation](https://news.blizzard.com/en-us/article/19940901/teaming-up-exploring-archon-mode)
- **Information.** Command hotkeys and health displays aid rapid decisions. Sight and explored terrain can matter independently of weapon range. Choke points affect how many units can fire. [Special Control](https://news.blizzard.com/en-us/article/4552955/game-guide-special-control) · [Map Elements](https://news.blizzard.com/en-us/article/4546768/game-guide-map-elements)

## Underneath an attack

| Question | What the reference supports |
| --- | --- |
| Can this unit move and fire? | Unit data connects movement, abilities, command buttons, passive behaviors, weapons and turrets. A unit can have multiple weapons. Speed, turning and acceleration are independent settings. [SC2 Editor Tutorials, Units](https://s2editor-guides.readthedocs.io/New_Tutorials/04_Data_Editor/059_Units/) |
| When can it fire? | Target preferences, allowable movement and firing arcs are configurable. The initial attack delay and time between repeated attacks describe different aspects of the attack. [Weapon fields](https://sc2mapster.wiki.gg/wiki/Data/Weapons/Legacy) · [Damage Point](https://liquipedia.net/starcraft2/Damage_Point) · [Weapon period and damage example](https://s2editor-guides.readthedocs.io/Classic_Tutorials/03_Data_module/2/) |
| When does damage arrive? | Hitscan resolves at release. A projectile has travel time. Guidance, impact effects and presentation can be separate. A visible tracer alone cannot establish hit time. [SC2 Co-op combat guide](https://starcraft2coop.com/guides/generaltips) · [Missile Movers](https://s2editor-guides.readthedocs.io/Classic_Tutorials/04_Misc/missile-movers/) · [Launch Missile](https://sc2mapster.wiki.gg/wiki/Data/Effects/Launch_Missile) |
| What was hit? | Shields absorb damage before health in standard examples. Defenses can apply per hit, so two hits of five need not equal one hit of ten. Custom effects can change the calculation. [Blizzard's shield guide](https://news.blizzard.com/en-us/article/5963101/game-guide-protoss-shields) · [Damage calculation](https://liquipedia.net/starcraft2/Damage_Calculation) |
| What does a cast mean? | A command can execute without choosing a target or request a point or unit. Filters, costs, validation, channels, repeated effects, passive buffs and automatic casting are separate concerns. [Instant abilities](https://sc2mapster.wiki.gg/wiki/Data/Abilities/Effect_-_Instant) · [Targeted abilities](https://sc2mapster.wiki.gg/wiki/Data/Abilities/Effect_-_Target) · [Validators](https://s2editor-guides.readthedocs.io/New_Tutorials/04_Data_Editor/071_Validators/) |

## Implications for this project

The map contributes [tickets, bank rules and combinations](economy-and-units.md), [the circular wave and deadline](run.md) and [specialty bonuses](progression.md). The RTS layer decides how players position the units they receive, which enemies they attack and when a hit lands. A timed wave exposes the difference between a shot launched before the deadline and a shot that arrives before it.

The team’s [control checklist](../rts/controls.md) and [combat rules](../rts/combat.md) define the intended behavior for our original game. They include proposed shortcuts and edge cases that have not been verified against an Arcade match.
