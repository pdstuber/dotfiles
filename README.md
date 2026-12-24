# dotfiles

Plain symlinks, driven by `links.txt` and one bash script, `dotfiles.bash` (linked as `dotfiles`). Editing a file in `~` edits the repo.

## New Mac

1. `xcode-select --install` (Command Line Tools; Homebrew builds from source without bottles).
2. Install [Homebrew](https://brew.sh) and rustup (`curl https://sh.rustup.rs | sh`); `tools.txt` needs rustup for its `cargo`/`rustup` lines.
3. `git clone https://github.com/pdstuber/dotfiles.git ~/dotfiles`, then copy the MonoLisa font to `config/fonts/` (gitignored, paid).
4. `~/dotfiles/dotfiles.bash apply` links everything, runs `brew bundle`, copies fonts and installs the tools in `tools.txt`. Add `~/.local/bin` to `PATH` to call it as `dotfiles`.
5. Fish as login shell: `echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells; chsh -s /opt/homebrew/bin/fish`.
6. One SSH key per machine for GitHub auth and commit signing (identity and `gpg.format ssh` are in `config/git/config`; put a per-machine override such as a work email in `local/git/config`). Empty passphrase: git signs with the key file directly. Do this before cloning projects, their remotes use SSH:
   ```
   ssh-keygen -t ed25519 -C "$(scutil --get ComputerName)"
   gh auth login -p ssh --skip-ssh-key -s admin:public_key,admin:ssh_signing_key
   gh ssh-key add ~/.ssh/id_ed25519.pub --type authentication -t "$(scutil --get ComputerName)"
   gh ssh-key add ~/.ssh/id_ed25519.pub --type signing -t "$(scutil --get ComputerName)"
   ```
7. By hand: Temurin 21 (adoptium.net installer; `sdkmanager` needs it), Android SDK via `sdkmanager` (root `/opt/homebrew/share/android-commandlinetools`; point Godot's `android_sdk_path` there; steps in the-last-hearth `spikes/README.md`), launch-at-login for Stats and Caffeine, sign in to Claude Code and Codex, install the Grok and bunny CLIs and sign in, trust ponytail's hooks in Codex (`/hooks`). Wanted agent skills (`tools.txt` has no skill kind): `npx skills@latest add -g mattpocock/skills` (grilling) and `vercel-labs/skills` (find-skills); `claude-update --skills` refreshes them.
8. Games (Xcode, Godot export templates, AVD: see the-last-hearth `spikes/README.md`; headless tests need only `godot`): clone `git@github.com:pdstuber/the-last-hearth.git`, `hells-verdict`, `wargrid` and `wargrid-private` (private notes) into `~/projects`. Gitignored files to copy from the old Mac: `the-last-hearth/spikes/local.env`, `the-last-hearth/tools/paper-run/runs/`, and `~/.claude/projects/-Users-<you>-projects-*/memory/`.

## Daily

- Edit files in `~`; the change lands in the repo. Commit with `git -C ~/dotfiles`.
- New config: `dotfiles adopt <path> config/<tool>/<file>` moves it into the repo and adds the `links.txt` line.
- An app replaced a link with a real file (gh does this): `dotfiles adopt <path>` keeps the app's version in the repo; review it with `git diff`.
- `dotfiles link` never overwrites a real file; it reports a conflict instead.
- Package: add to `Brewfile` (brew/cask) or `tools.txt` (`kind name [source]`: uv, cargo, rustup, node, fisher, copilot-plugin, claude-plugin, codex-plugin; plugin source is the marketplace repo, skipped when that CLI is absent). Machine-specific apps can stay manually installed.
- `codex-update` refreshes Git marketplaces and re-adds enabled plugins from Git and remote sources. It skips local and default plugins. Add `--skills` to update shared global skills too.
- Fish plugin: `fisher install <repo>` installs to `~/.local/share/fisher` (not the repo) and records it in `config/fish/fish_plugins`; commit that file. Tide: base preset is the `tide configure --auto` line in `dotfiles.bash`; personal tweaks go in `config/fish/conf.d/tide.fish`.
- Secrets or app state: add the path to `drift-ignore.txt`.

## Drift check

`dotfiles check` exits 1 if anything differs: links, folder permissions, stale links into the repo, unmanaged `~/.config` entries, Brewfile (missing only; extra packages are fine), `tools.txt`, VS Code extensions, uncommitted repo changes. A function saved with `funcsave` shows up as an uncommitted repo change.

`bash test.sh` runs the script's tests in a temp home.

## Layout

- `config/<tool>/`: the files; `links.txt` maps each to its target
- `config/fonts/`: font source, copied by `dotfiles install`
- `config/agents/AGENTS.md`: agent instructions for the home Macs (Claude Code, Codex). The work Mac's Copilot config lives in its own private repo in `local/`.
- `config/claude/rules/`: Claude-only rules, linked into `~/.claude/rules/`.
- `local/`: gitignored, per-machine; on the work Mac a clone of a private repo. `local/fish/conf.d/*.fish` is sourced, `local/fish/functions/` autoloads, `local/links.txt`, `local/Brewfile` and `local/tools.txt` extend the root files. Never reference `local/` contents from tracked files: this repo is public.
