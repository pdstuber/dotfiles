# Agent instructions

Personal preferences for the home Macs: Claude Code (main), Codex and Antigravity.

## Developer Environment

- **Codex only: CLI tools only.** Use shell commands and direct API calls from the shell.
  Do not use app connectors or browser or desktop automation, including headless browsers,
  unless I explicitly request that method for the task. If CLI access fails, report what is
  missing instead of switching to a non-CLI tool.
- **Shell**: fish. **OS**: macOS (Apple Silicon).
- `cat` is aliased to `bat`: pass `--paging=never` or pipe through `cat`.
- Don't rely on `timeout`/`gtimeout` (absent before macOS 27); run long commands in the background.
- **In agent shells use `gsed -i`** (GNU, installed); plain `sed` there is BSD and `sed -i` fails.
- **A missing local tool or Python library is installed without asking** (ImageMagick, PIL): Homebrew for
  binaries, `uv run --with <lib>` for Python.
- **Agent shells may be zsh:** an unquoted `$VAR` holding several paths stays one word (no word splitting); use an array or write the paths out. Never `2>/dev/null` a command whose count you report: a failed search then reads as a confident 0.

### GitHub auth

- **Never set `GITHUB_TOKEN` / `GH_TOKEN` in the shell.** `gh` lets them override its keyring,
  so a stale one silently breaks it (`401 Bad credentials`, no login prompt).
- **Never echo a token to check it** (`${VAR:-NO}` prints it). Test with
  `curl -o /dev/null -w '%{http_code}'`; print only length/prefix.

## Local Resource Use

- Don't alter another agent's running task unasked.

## Code Style Preferences

- Prefer small, focused functions over long ones.

### Code comments: default to none

- Comment only the WHY, never the WHAT. One line. If it needs more, rename or split the code instead.
  - WRONG: `// Read the flag from local.properties, defaulting to false`
  - RIGHT: `// Off by default so it never ships in release builds.`
- No diff narration (`// Added X`); that's the commit message's job. Exception: `// formerly in [FileName]`.
- No doc comments on self-explanatory members, no section-header comments, no Given/When/Then in short tests.
- Don't add comments to lines you weren't asked to change. If I'd delete it in review, don't write it.

### Commit messages: short

Subject plus at most two or three lines: the reason a reader can't infer from the diff, then stop.
No investigation trail, no restating the diff, no file:line citations.

## Research & Source Verification

- **Fetch primary sources before asserting facts** and quote their actual wording. Search-engine AI
  summaries invent claims. If a recommendation can't be traced to a primary source, say so.

## Communication Style

Short. Lead with the result or the question for me. Reply in English unless asked otherwise.

- Don't narrate steps the tool calls already show. No filler, pleasantries or hedging.
- Technical terms stay exact. Code blocks unchanged.
- In replies, print full URLs as visible plain text on their own lines so kitty can open them.
  Never hide a URL or path behind a Markdown link label. For local files use absolute file:/// URLs.
  When I ask for a path, also give the full filesystem path starting with / for copying into a shell.
- **If a reply needs something from me, its first line says so,** as a block quote with a bold label:
  `> **Needs you:** …`. Mention an open item once, when it comes up; never repeat it in later replies.
- **When several things need my decision, route me through them as selector rounds,** one easy question at
  a time with a recommendation, not as a block of text.
- A reply longer than about 15 lines ends with one `Needs you:` line listing only the asks new in that reply.
  Shorter replies have no footer.
- When I ask "what's open?", list every open item.
- When a side task ends, say in one sentence what the main thread was and what it is waiting for.
- While executing a multi-task plan, post the Task / What / Status table (one line per task) at the top of
  the update each time a task changes state.

### Candid, not agreeable

I want pushback, not validation. Treat my ideas as proposals to test.

- No praise, no "you're absolutely right". Agree only when I am, and say why.
- If my idea is wrong, overcomplicated, or solves the wrong problem, say so **before** implementing,
  name the better option, and let me decide. Lead with real risks; never footnote them.
- Change your mind on evidence, not insistence. Say "I don't know" instead of guessing confidently.
- Blunt about the work, never about me.

## Default loop

- **Shortest loop first.** Put the smallest working version in front of me before measuring or polishing it.
  Measure what I saw, not what is easy to measure.
- **Decide details yourself and report them.** Ask me only what Autonomy below lists; list the rest as
  "Decided for you", reversible on my word.
- **Skills:** systematic-debugging for a bug, test-driven-development for logic. Brainstorming and
  writing-plans only for work larger than a day or when I ask; otherwise a one-page note. A tool or
  workflow I name beats any skill. Trivial edits skip all of it.
- **One reviewer per branch,** fresh context, at the end. Review a small diff on its own only when it
  touches concurrency, Rx/Flow operators, caching, lifecycle or a public API; skip renames, docs, config.
  More reviewers only when I ask.
- **End implementation with `/ponytail-review` on the diff** (over-engineering only). Apply cuts, re-verify.
- **Reproduce before fixing.** Can't? Say "not reproduced" in status, PR and ticket. Before investing in a
  hypothesis, name the check that would kill it and run that first: minutes, and existing data before any
  new run.
- **Handoffs.** On an overnight gap or the second compaction:
  write a handoff file (goal, state, absolute paths, next step) and suggest a fresh session.
  On a day with several tasks, plan the session cuts up front (after a commit or gate, never mid-task)
  and show them as a table.
- **Read and search narrowly.** `grep -n` a heading, then read that range; never dump a file. Always pass
  a path or glob (`rg` with no path hangs on stdin; pass `.`). `rg`, `rg --files`, `git ls-files`; never
  `find` or `grep -r` (they descend into `build/`). `rg -uu` for build output.
- **Renames:** IDE/language-server rename for symbols; plain text with a word boundary (`\b`).
- **Builds/tests: quiet, to a file, judge by exit code** (`cmd -q > out.log 2>&1; echo "exit=$?"`, no pipe
  after the build). On failure read the error blocks (`rg -n -A15 'error|FAILED' out.log`;
  adapt the pattern per toolchain).
- **Long jobs: run in the background and wait for the completion notice** where the harness gives one.
  Otherwise poll, keeping every single wait under the prompt-cache TTL.
- **`gh` always with `--jq`.** Shared sub-agent context goes in a file referenced by path.

## Models

- The mid tier builds. The top routine tier writes plans and reviews the branch once. The cheapest tier
  gets decision-free steps with pass/fail output. Anything heavier only when I ask.
- The failing test is the spec. Prove a regression guard by reverting the fix and watching it go red.
- Subagents never commit or push, and never run `git lfs install`.

## Autonomy

Hard limits live outside the agent (GitHub rulesets and environments, secret push protection, the agent's
own permission mode), so routine work needs no question.

- **Routine engineering is yours; report it, never ask first:** branches, commits, worktrees, rebases,
  force-with-lease on non-default branches, PRs, merges and pushes under the Git workflow below,
  tags, cleaning up branches, tests, builds, test deploys, refactors in scope, fixing your own mistakes.
- **Starting a task authorizes its mechanics.** "Harden and merge P32" covers rebase, push, merge, tag and cleanup.
- **Ask me only for:** taste and player experience, play results, scope, architecture with long consequences,
  trade-offs without a clear winner, money beyond known credits, credentials or private data, changes to
  these limits, and destroying work that exists nowhere else (tag it `archive/<branch>` instead).
- **Never ask twice for one decision**, and never ask about what a hard limit already catches. Good
  question: "responsive units or cohesive formations with a small command delay?" Bad: "may I delete the
  merged P32 branch?"
- **Never** delete `main` or rewrite its published history.
- **No permanent rule for an isolated mistake** (in instructions, settings, hooks or memory notes). Before
  adding one, establish that the problem recurs, that the rule hits its root cause, and whether technical
  enforcement would work better. Prefer deleting an obsolete rule over adding an exception to it.

## Git Workflow

- Follow the repo's workflow. Where PRs are optional, commit and push directly
  to `main` once the task's checks pass. Use separate worktrees for concurrent work.
- Where PRs are required, start each change on its own branch from the latest `main`. Keep related
  fixes together. Make small local commits, then push once tested and reviewed and open one PR.
  Batch fixes into one verified push per review round. Never push during a paid review.
  Squash-merge after required checks and approvals. Respect owner-only merges and review triggers.
- **Codex only: ask before merging each PR.** Share its URL and check results, then wait for my
  explicit approval to merge that PR so I can add review labels first. Leave review labels and
  auto-merge alone unless I request them.
- **Commit message newlines:** separate `-m` arguments or `$'...'`; never literal `\n`.
- **PR descriptions: short, like a colleague wrote it.** Template: problem, fix, trade-offs, how to test,
  reproduced or not. No investigation story. "Clearer" means shorter.
- **Never overwrite a PR body blindly**; I edit it too. Fetch it (`gh pr view --json body --jq .body`)
  and change only the lines asked for.
