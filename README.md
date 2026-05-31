# Dotfiles

Minimal dotfiles for macOS/Linux dev setup.

Includes:

- Ghostty config
- zsh aliases and prompt
- tmux config
- GNU Stow-based installation

No secrets, API keys, SSH keys, or company-specific config should go in this repo.

## Install

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
brew bundle
./install.sh
```

## Homebrew

`brew bundle` installs or updates the packages listed in `Brewfile`.

This repo currently asks Homebrew for:

- `stow`
- `git`
- `tmux`
- `ripgrep`
- `fd`
- `fzf`
- `jq`
- `tree`
- `bat`
- `eza`
- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

If Homebrew installs are not allowed on a machine, do not run `brew bundle`.
Install `stow` through the approved method for that machine, then link the configs manually:

```bash
cd ~/dotfiles
stow -v -t "$HOME" ghostty zsh tmux
```

To check what is already installed without installing anything:

```bash
brew bundle check
```

To see each Brewfile package marked as installed or missing:

```bash
for pkg in stow git tmux ripgrep fd fzf jq tree bat eza zsh-autosuggestions zsh-syntax-highlighting; do
  if brew list --formula "$pkg" >/dev/null 2>&1; then
    echo "installed: $pkg"
  else
    echo "missing:   $pkg"
  fi
done
```

## Claude Code workflow

For a larger project, use Claude Code in phases instead of asking it to build everything in one shot.

Start with a clean branch:

```bash
git checkout -b claude/project-v0
```

Put the project brief somewhere Claude can read:

```bash
mkdir -p docs
cp path/to/brief.md docs/PROJECT_BRIEF.md
```

Then start Claude Code:

```bash
claude
```

Inside Claude Code, run:

```text
/init
```

This scans the repo and creates or updates `CLAUDE.md`. Keep repo-specific commands, architecture notes, coding standards, and test/build instructions there so Claude sees them every session.

First make Claude understand the repo without editing files:

```text
Read the repo and docs/PROJECT_BRIEF.md. Do not edit files yet.

Give me:
1. What this repo currently does
2. The tech stack
3. The main architecture and important files
4. What parts seem missing for the project brief
5. Any unclear requirements I need to answer before implementation
```

Then turn the brief into a spec:

```text
Based on the repo and docs/PROJECT_BRIEF.md, interview me on anything ambiguous.

Ask only high-leverage questions about product behavior, data model, UI/UX, edge cases, auth, persistence, and testing.

After I answer, write docs/SPEC.md. Do not implement yet.
```

Once `docs/SPEC.md` exists, ask for a phase plan:

```text
Read docs/SPEC.md and the repo.

Create docs/TASKS.md with implementation phases.

Each phase should include:
- Goal
- Files likely touched
- Exact acceptance criteria
- Tests or manual verification
- Out-of-scope items

Do not code yet.
```

Implement one phase at a time:

```text
Implement Phase 1 from docs/TASKS.md only.

Rules:
- Follow the existing repo architecture.
- Do not rewrite unrelated code.
- Do not change public APIs unless required by SPEC.md.
- Add or update tests where reasonable.
- Run the relevant test/build command.
- At the end, show me the git diff summary and verification results.
```

Review after each phase:

```text
Review the current git diff against docs/SPEC.md and docs/TASKS.md.

Look for:
- Missing requirements
- Bugs
- Security issues
- Broken edge cases
- Repeated or over-engineered code
- Files changed outside scope

Report issues first. Then fix only the correctness issues.
```

Use this loop:

```text
repo + brief doc
-> /init
-> repo understanding
-> docs/SPEC.md
-> docs/TASKS.md
-> Phase 1
-> test/build
-> git diff review
-> commit
-> /clear
-> Phase 2
```

Use `/clear` between unrelated phases so Claude starts each phase with cleaner context.

Do not ask:

```text
Here is my repo and brief. Build the whole thing.
```

Ask:

```text
We are working from an existing repo. The repo architecture is the source of truth. First understand the repo and write a spec. Then create a phased task plan. Then implement one phase at a time with tests and git diff review.
```

## Useful commands

```bash
tw        # create/attach tmux work session
tc        # create/attach tmux claude session
tls       # list tmux sessions
gconf     # edit Ghostty config
zshrc     # edit zsh config
sz        # reload zsh
gs        # git status
gd        # git diff
gap       # git add -p
```

## Important

Do not put the following in this repo:

- SSH private keys
- API keys
- `.env` files
- GitHub tokens
- company-specific hostnames/scripts
- HRT code, paths, or internal config
