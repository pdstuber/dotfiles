# Claude model routing

Claude Code routing (Codex and Antigravity do not read this file). It refines the shared "Models" section.

Pin `model` and `effort` on every subagent and workflow stage. Explicit asks and project files override.

| Stage | Model | Effort |
|---|---|---|
| Scout, list, count, transcribe, run checks and digest the output | Sonnet | low |
| Code-reference and fact checks | Sonnet | medium |
| Implement a task, and fix what its review found | Sonnet | high |
| Write a plan or design; diagnose a block; review the whole branch once | Opus | high |
| Judging between options, a contested design call, an adversarial verify, a diagnosis that failed once (a few calls, never a whole stage) | Fable | high |

Fable outside the table only when the owner asks; on a Fable main session keep decisions there and hand building and
fact-finding to Sonnet or Opus agents.

Only when the owner asks: a second reviewer, ultracode. Exception, by default (user, 2026-12-07): consult Codex `gpt-6.2-astra` when a delegation trigger in the Wargrid `codex-handoff.md` (private) applies, once per decision, under its briefing, result and quota rules; the gate's reviewers stay as the project files set them.
