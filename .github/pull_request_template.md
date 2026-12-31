## What changed and why?

Link the plan item or decision. Flag changes to odds, saves, controls or shared scenes.

## How can the other developer verify it?

Include commands or reproduction steps and the result. For random behavior, include a seed.

For gameplay changes, list affected IDs from `docs/rts/controls.md` and `docs/rts/combat.md`. Record Windows and Linux results separately, including any untested inputs. The import check alone cannot verify interactive controls.

For performance-sensitive changes, use `docs/performance.md`. Include the fixture, hardware, before/after worst frame, count of frames over 1/240 second and whether the replay produced the same outcome. Flag unmeasured results.

- [ ] Checked the diff for local files and missing Godot sidecars
- [ ] Ran the relevant checks and noted anything untested
