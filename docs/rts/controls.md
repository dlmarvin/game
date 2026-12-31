# Version one RTS controls

[Build plan](../plan.md) · [Combat rules](combat.md) · [SC2 sources](../reference/rts.md)

**Every row below is required in the first playable version.** Build and exercise the full control set in the first development milestone. Put sample objects on the test board for actions whose game systems come later. Connect them to the actual systems and retest before version one. A visible button, a placeholder callback or a keyboard binding by itself does not pass.

This is the proposed keyboard and mouse layout for our game. The behavior is the requirement. Bindings are editable defaults. The scope is in-match play on Windows and Linux. The solo board has a home structure, mobile and stationary defenders, enemies and a unit bank. Worker-style shortcuts find idle defenders. Communications use a local message history and map markers in solo. This plan makes no assumption about an online service.

## First test board

Start zoomed in enough that some of the board lies outside the view. Include two friendly clusters with matching types, a mixed selection with two casters, one stationary defender, a home structure, a blocked area with a narrow passage, a ground target and an air target. Give one attacker a direct shot and another a slow projectile. Include a moving enemy that leaves and returns to range, a minimap, two alerts, and a way to draw, store, withdraw and merge test units. Use simple original shapes with distinct silhouettes.

Each row doubles as a manual test. Begin with the stated selection or pointer position, perform the gesture and check the expected result. Exercise both on-screen and keyboard paths where offered.

## Selection and groups

| ID | Gesture | Expected result |
| --- | --- | --- |
| S01 | Hover, left-click a friendly, enemy or empty ground | Highlight the target. Select one owned unit, inspect an enemy read-only, or clear selection. Selecting never orders movement. |
| S02 | Left-drag in any direction | Draw a screen-space rectangle and select intersecting owned units on release. Ignore enemies. Prefer mobile defenders over buildings in a mixed box. A stationary-only box still works. |
| S03 | Shift-click or Shift-drag | Toggle one member. A box adds missing units, or removes the enclosed set if all are already selected. Never duplicate IDs. |
| S04 | Double-click or Ctrl-click an owned unit, optionally with Shift | Select matching types visible in the play area. Shift applies the set edit from S03. Off-screen copies stay out. |
| S05 | Click an individual icon in the selection panel | Isolate that unit. Shift removes it. Ctrl keeps its type within the current selection. Ctrl+Shift removes its entire type. Preserve order and page through large selections. |
| S06 | Tab or Shift+Tab, or click a type tab | Cycle the active subgroup in either direction. Update the command card and caster information. Retain the complete selection for shared orders. |
| S07 | F1, Ctrl+F1, F2, or the matching HUD buttons | Cycle and center idle mobile defenders, select all idle defenders, or select all fielded mobile combat units including off-screen units. Double-tap F2 to center. Exclude banked units and structures. |
| G01 | Ctrl+0–9, then the digit once or twice | Replace that control group, recall it without camera motion, or center on it on rapid double press. Keep a visible count and representative icon for all ten slots. |
| G02 | Shift+digit or Ctrl+Shift+digit | Add selected IDs to that group or subtract them. Other groups stay intact. Allow clearing a slot from its HUD menu. |
| G03 | Alt+digit or Alt+Shift+digit | Replace or extend that group and remove the assigned units from other groups. Keep unrelated members in the other slots. |
| G04 | Click or double-click a group slot, use its edit menu | Recall or center. Expose assign, add, subtract, exclusive assignment, exclusive add and clear. An empty slot cannot redirect an order or jump the view. |

For crowded clicks, use the nearest eligible projected silhouette, with a stable ID tie-breaker. Ignore particles, selection rings and floating numbers. Keep the active subgroup if it survives a membership change. Never issue commands to an inspected enemy.

## Camera, minimap and visibility

| ID | Gesture | Expected result |
| --- | --- | --- |
| C01 | Move the pointer to an edge or corner, or hold arrows | Pan in screen directions, normalize diagonals and stop at map bounds. Give edge and keyboard pan independent settings. Disable edge scrolling when unfocused or outside the window. |
| C02 | Hold middle mouse and drag | Pan without losing selection, ordering a unit or confirming a cast. Support speed and inversion. Release or focus loss ends the drag. |
| C03 | Wheel or Page Up / Page Down | Zoom within limits. Keep the terrain under the pointer stable for the wheel and the center stable for keys. Scrolling a panel only scrolls that panel. |
| C04 | Hold Insert or Delete, then release | Temporarily rotate the view left or right by a quarter turn and return to the original heading. Picking, arrows, minimap footprint and drag selection still align. |
| C05 | Ctrl+F or click the large portrait. Ctrl+Alt+F or double-click the portrait | Center once or toggle following the selection. Track remaining members when one disappears. Manual pan, a jump or an empty selection ends follow. |
| C06 | Ctrl+F5–F8 to save, F5–F8 to recall. Add Shift for slots 5–8 | Store eight independent camera locations. Restore the point and zoom without changing selection. Reassign safely. An empty bookmark gives feedback. |
| C07 | Backspace, Space, or click an alert | Cycle home structures, cycle recent notifications newest first, or jump to one event. Keep the event position when its subject disappears. |
| C08 | Left-click or drag on the minimap | Jump or sweep the camera. Draw the visible footprint, track direction, teams and recent pings. Clamp the footprint when zoomed out. |
| C09 | Right-click or confirm a targeted order on the minimap, optionally with Shift | Use the same board coordinates and validation as a world order. Permit waypoints, patrol, attack-move, focus on a visible enemy marker, rally and abilities marked for minimap targeting. Show an invalid cursor for unsupported targets. |
| C10 | Alt+T and Alt+F, or minimap switches | Toggle terrain detail and player versus relationship colors. Keep ownership readable with shapes as well as color. |
| C11 | Hold Alt, use [ or ], or change display settings | Reveal all, friendly or hostile health bars. Offer always, damaged, selected and temporary display. Distinguish health, shields and energy. Release restores the chosen mode. |
| C12 | Hover a weapon, ability, upgrade or order indicator | Show effective range and minimum range, area preview, target filters, current modifiers, costs, cooldown or invalid reason. Show queued paths, focus target and rally flag for the selection. |

The default view is elevated and angled with a stable heading. Keep the board readable when zoomed out. Use a common board plane for the camera, minimap and simulation. A 2D or 3D renderer must pass the same targeting tests. The first board has full visibility. Visibility, identification and attack eligibility remain distinct.

## Orders and movement

| ID | Gesture | Expected result |
| --- | --- | --- |
| O01 | Right-click ground or choose Move (M), then left-click | Move to the destination. Pass enemies without auto-engaging. On arrival resume idle behavior or the next order. Explicit Move onto an enemy's location remains a move. |
| O02 | Right-click a hostile unit or press A and left-click it | Focus that exact ID. Approach if needed, fire and pursue within legal bounds. If it dies, advance the queue or return to idle. Never silently reinterpret an invalid enemy as a ground click. |
| O03 | A then left-click terrain | Attack-move. Engage eligible contacts along the route and resume the original destination when clear. An untargetable flyer cannot stall a ground-only attacker. |
| O04 | Right-click a friendly mobile unit, or choose Follow | Maintain spacing behind the moving unit. Follow a friendly via explicit command even where right-click offers another interaction. Reject following oneself. |
| O05 | S or Stop | Cancel the current order and remaining queue, brake, then resume normal idle acquisition. A nearby target may provoke pursuit. |
| O06 | H or Hold Position | Stay on the current spot. Turn and shoot in range. Skip targets that would require walking. Remain anchored until another order replaces Hold. |
| O07 | P then left-click a point | Patrol between the starting point and the destination, engage, then resume the route. Shift+Patrol extends the route. Show its waypoints. |
| O08 | Hold Shift while issuing orders or casts | Append per unit in issue order. A normal order replaces pending work. Show the queue and waypoints. Skip invalidated targets with feedback. Reject overflow visibly. |
| O09 | Select home, right-click ground or a friendly, or use Rally (R) | Set a fixed or following rally. Shift adds waypoints. Display the rally path. The next mobile draw travels it while deployed units keep their orders. |
| O10 | Use a mixed group to move through the passage and spread out | Assign reachable destinations around the click, avoid stacking, respect collision radii and keep the group moving around blockers. Stationary units stay put. Report partial success and unreachable destinations. |
| O11 | Toggle weapons from the card or Alt+Z | Suppress automatic basic fire, keep movement available and allow explicit re-enable. Distinguish this state from Hold and Stop. Show the state for each unit. |

A queued Hold anchors on arrival. A queued Stop is a brake at that step. An immediate Stop clears everything. Patrol, Follow and Hold can run indefinitely. A player can replace them, cancel the active order or remove queued entries through the order panel. Draw routes from the actual per-unit queues.

## Command card, casting and cancellation

| ID | Gesture | Expected result |
| --- | --- | --- |
| A01 | Click a command button or press its displayed binding | Both routes submit the same intent. Common orders reach all eligible members. Type-specific actions use the active subgroup. Display unavailable reasons, remaining charges, toggles and timers. |
| A02 | Use a no-target action or a stance toggle | Apply once per deliberate press, or switch persistent state. Holding a toggle does not oscillate. Show passive traits and conditions without presenting them as active buttons. |
| A03 | Choose a unit, ground, area or direction ability | Enter targeting. Show cursor, shape, valid recipients, cast radius and approach path. Confirm by left-click. For direction, drag to aim and release. Reject invalid targets without charging. |
| A04 | Right-click an autocast-capable button | Toggle it for eligible members. Show on, off or mixed status. Automatic use observes filters, cost, cooldown, stance and current manual intent. Right-click on the card never moves a unit. |
| A05 | Cast from several selected casters, repeat or Shift-queue | A single-caster skill chooses one eligible caster per order. An explicitly group-wide command reaches all eligible units. Show who will cast. Repeat with the next available caster. |
| A06 | Use normal confirmation, quick cast or held repeat on eligible actions | Expose per-action activation options and a second confirm binding. Repeat obeys cooldowns, resources and a rate limit. Never repeat an irreversible sale, merge or purchase from keyboard echo. |
| A07 | Right-click or Esc while targeting. Use Cancel on a queued order or channel | Dismiss the preview first without issuing a contextual order. Cancel an uncommitted cast without cost. A released attack and completed channel ticks stand. Show remaining channel time and interruption. |

## Lottery board and interface

These are suggested bindings for our version. They connect the [map mechanics](../reference/economy-and-units.md) to normal RTS controls. Use a persistent home shortcut and contextual command pages. Preserve a player's field selection when opening them.

| ID | Gesture | Expected result |
| --- | --- | --- |
| L01 | B or the shop button. Use the ticket, gas, upgrade and savings controls by button or displayed key | Show pools, prices, locks, balances, interest and confirmation. Place a draw at a free home spawn, honor rally and offer a jump to the new unit. Keep the current camera and group by default. |
| L02 | Open recipes with V, choose inputs from field icons or bank, preview, confirm or cancel | Highlight qualifying units, protected units, missing requirements and alternatives. Bind exact IDs. Prevent a change in selection or a stale preview from spending other ingredients. |
| L03 | Ctrl+K for the bank, Ctrl+C to store, Shift-click a slot to withdraw, Alt-click to set automatic storage | Show per-type counts, protected status, eligibility and field destination. Offer explicit buttons for each action, ordinary auto-merge and the proposed reserve action. |
| L04 | Use the selected-unit panel to mark, protect, unprotect or sell. Shift+Z opens sale review | Show exact units and payout. A protected unit needs deliberate unprotection. Esc returns to the unchanged selection. Expose separate rank and enhancement actions with price, odds and a preview of what can change. |
| L05 | Use the home power, progression, specialty, title and loadout pages | Provide remappable actions and visible buttons to open, navigate, inspect, confirm or back out. Preview the cost, target and effective time. Target a board power while keeping selected defenders. |
| U01 | Alt+G then click, or Alt-drag on the world or minimap | Create a location ping or choose attack, defend, incoming or retreat from a radial menu. Show it on both views and in local history. Do not move the selected group. |
| U02 | Enter or Alt+Enter, type, send with Enter or cancel with Esc | Open the message or command field with the appropriate audience. Solo records local messages and command results. Text editing captures digits, shortcuts, clipboard and arrows. |
| U03 | Esc, pause control, options, resume, restart or exit | Back out one context at a time. In free play open the pause menu. Pause the solo simulation including missiles and cooldowns. Confirm destructive session actions. |
| U04 | Open controls and change bindings | Provide mouse and keyboard bindings, a standard and a grid command layout, primary and alternate keys, conflict detection by context, restore defaults, sensitivity, drag threshold, double-tap interval and a persistent local profile. Reflect changes immediately in labels. |
| U05 | Switch windows mid-drag or while holding modifiers | Release pointer capture, cancel unfinished gestures, reset held keys and halt edge pan. On return, require a fresh press. Commands already accepted stay in the simulation. |

In the standard layout use Q, W, E, D and F for active ability slots, F3 to select home and F4 for the run overview. Reserve the number row for control groups during live play. For grid users, map the card rows to Q–T, A–G and Z–B. Move conflicting global actions such as the shop and recipe shortcuts to visible alternate bindings in that preset. Show and resolve modifier conflicts, including those with the operating system, when applying a profile.

## Rules that apply across the catalog

1. **One gesture, one owner.** Text and modal dialogs take priority, then the active HUD region, then world targeting, then ordinary selection and orders. A minimap target is handled by the minimap. Capture drags at press time. Never forward a release over the shop to the board. Esc and right-click cancel targeting before other actions.
2. **Resolve modifiers exactly.** An exclusive group edit cannot also recall the group. Shift on a unit icon edits the selection. Shift on a bank slot withdraws. Shift on terrain while issuing an order appends. Rebinding one context must preserve the others.
3. **Protect intent through roster changes.** Use permanent instance IDs. On death, sale, storage or consumption, remove the departed member from field selection, pending casts and every group. A banked unit has no active orders. A withdrawal starts fresh. When a merge consumes a selected input, select its output alongside unaffected survivors. Replace consumed members in their groups with the output once per group. Keep unrelated orders and camera position.
4. **Give immediate feedback.** Show distinct cursor shapes, hover outlines, ownership rings, a click marker, order lines, valid and invalid placement, active subgroup, cast progress and a reason for rejection. Pair sound with a visual cue. Avoid replaying confirmations for every member of a large group.
5. **Keep preferences local.** Persist input profiles outside the run. Reset selection, control groups, camera bookmarks, routes, targeting and alerts on a new run. Camera motion, hover and selection alone must consume no gameplay randomness.

## Version one sign-off

Test **every ID above** on Windows and Linux with default controls and a saved remap. Record the build, platform, ID, gesture, expected and actual result in the PR. Exercise a windowed and full-screen view, scaled UI and an off-center zoom. Confirm each action is reachable without editing a config file. Include these combined checks.

- Box a mixed group, edit via portraits, assign and split groups, jump across the map, then recall a group and cast with one subgroup. The other units keep their movement orders.
- Queue a minimap attack-move, two focus targets and a Hold. Remove the first target before contact. The second target and final Hold still execute.
- Rotate and zoom over a moving unit, begin targeting, switch windows, then return and open the shop. No unwanted shot, purchase or movement occurs.
- Select two ingredients across overlapping control groups, merge while a projectile is traveling, then recall both groups. Each contains the output once and the shot resolves under its original owner.

A missing, disabled or untested control leaves version one incomplete. Reduce wave or unit variety first if the scope needs to shrink.
