# Working together

[GitHub](https://github.com/dlmarvin/game) holds the reviewed history. Use normal Git branches for independent work. Use YHDE when you want to edit the same scene together. Each developer needs their own checkout. Keep personal editor state, credentials and player saves off the shared project.

## First checkout

Install Git and [Godot 4.8 stable, standard build](https://godotengine.org/download/archive/4.8-stable/). These are the only required developer tools. Set your own Git author identity and use your own GitHub account. Clone with `git clone git@github.com:dlmarvin/game.git` or use the HTTPS steps below.

### Windows

Install [Git for Windows](https://git-scm.com/install/windows) with Git available on PATH. Run these commands in PowerShell. If you have an existing checkout, start inside it and skip the first two commands.

```powershell
git clone https://github.com/dlmarvin/game.git
Set-Location game
Expand-Archive -Path "$HOME\Downloads\Godot_v4.8-stable_win64.exe.zip" -DestinationPath .tools
.\tools\godot.cmd check
.\tools\godot.cmd edit
```

The extraction command assumes the standard x86-64 ZIP is in Downloads. Both executables stay together under the ignored `.tools` folder. If Godot is already installed elsewhere, skip extraction and set `$env:GODOT_BIN = 'C:\Tools\Godot_v4.8-stable_win64_console.exe'` to its actual full path before running the commands. The launcher also recognizes `godot.exe` on PATH. The `.cmd` launcher works from Command Prompt or PowerShell without WSL, Bash or execution policy changes.

### Linux and macOS

```sh
git clone https://github.com/dlmarvin/game.git
cd game
tools/godot.sh check
tools/godot.sh edit
```

The launcher checks `GODOT_BIN`, `godot` and `godot4` on PATH, `~/.local/opt/godot/godot` and the standard macOS app path. Set `GODOT_BIN` to an absolute executable path if needed.

### First open

You can also import `project.godot` in the Project Manager. Wait for the initial scan. The YHDE dock should appear. If necessary, check **Project → Project Settings → Plugins**. An empty scene tree and no configured main scene are expected at this stage. Avoid accepting a project conversion on a different editor version.

Check `git status --short`. A fresh clone should have no tracked changes after import. If it does, compare Godot versions and inspect the diff first.

## Independent changes

Start with the editor closed or disconnected from live sync. Start each feature from a clean checkout.

```sh
git switch main
git pull --ff-only
git switch -c feature/short-description
```

- Agree on the files each person owns for this change. Keep each screen, actor or panel in its own scene. Instance them from a small parent scene. Coordinate changes to that parent, `project.godot`, the input map and shared resources.
- Prefer text scenes and resources (`.tscn` and `.tres`). Use the Godot FileSystem dock for moves. Stage the matching `.uid`, `.import` and any updated references together. Keep filenames lowercase and use `snake_case`. The Linux check is case-sensitive.
- Coordinate edits to binary assets. The included plugin fits in normal Git. Before adding large, frequently revised art or audio, decide on the source formats, configure Git LFS for those paths on both machines and enable LFS checkout in CI. No LFS requirement today.
- Save, run the platform’s `check` command, review `git status`, stage the intended paths and inspect `git diff --cached`. Commit, then `git push -u origin HEAD`. Open a small pull request against `main`. Have the other person test it before merging. These are team conventions, independent of GitHub permissions.

If both people edited a scene, resolve the text conflict with one owner, reopen in Godot and inspect child order, resource IDs, signal connections and overrides. Recover from the last known good commit on a separate branch if needed. Keep both people's work until the result is verified.

## Live editing with YHDE

The repository includes [YHDE](https://github.com/YhdeDevelopmentOrganization/yhde-addon) 0.7.7, enabled in `project.godot`. A Git branch and a YHDE room are separate. Joining can sync files across machines. Check the proposed changes before accepting them.

1. Choose one person to commit. Both start at the same Git commit and create a dedicated pairing branch in each checkout. Compare `git rev-parse HEAD` and confirm there are no uncommitted changes. Avoid connecting a solo feature branch to a live room.
2. Open the dock. With your own accounts, select the team's existing project. If you need a new project, agree first, since creating one uploads the folder to that service. The owner can use **Invite people → Can edit**. Keep invite links private. GitHub access is separate.
3. Check the project name, both participants and any differences shown on joining. Cancel if unexpected local or room files would be replaced. Keep incoming code review enabled. Test by moving a disposable node together, undo it, save and verify the diff on both machines.
4. Save and let sync finish. Both use **Disconnect** before pulling, switching branches or resolving conflicts. Closing the editor alone can reconnect on the next launch. Leave YHDE GitHub snapshots on manual and avoid using them alongside a PR. A snapshot can stage the whole folder and push a branch directly.
5. The designated person runs the checks and opens one PR. The other compares their changes with that PR and commits or stashes any unique work before returning to `main`. Never blindly overwrite the second copy.

## What the check covers

[The workflow](.github/workflows/godot.yml) runs on Windows and Linux for pull requests and pushes to `main`. [The helper](tools/check.gd) checks the engine build and plugin version, then imports a temporary copy of the Git-visible files, including untracked work. Run it from a clean clone to check what a teammate actually receives.

Godot recovery mode skips tool scripts, editor plugins and native extensions. A normal headless import with YHDE enabled reported resource leaks on exit during setup. Disabling only the plugin left its native extension loaded. Recovery mode keeps automation separate from the interactive editor without editing the project. The check catches import errors and changed or missing generated sidecars. It does not exercise live sync, run the game or replace gameplay tests.

## Upgrades and third-party code

Keep the add-on release intact, including its [license](addons/yhde/LICENSE.txt), [native library license](addons/yhde/LICENSE-AGPL.txt), [third-party notices](addons/yhde/THIRD_PARTY_NOTICES.txt) and signature. [YHDE source and releases](https://github.com/YhdeDevelopmentOrganization/yhde) are maintained upstream. Coordinate upgrades in their own PR, update the version checks and CI checksum as applicable, and verify a fresh clone on both machines. See [Godot's version control guide](https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html) for generated files and LFS.
