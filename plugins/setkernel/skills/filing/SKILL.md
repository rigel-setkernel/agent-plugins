---
name: filing
description: How to file work at setkernel as a GitHub issue the Lead can release. Use when opening an issue for an agent or for Raghav, splitting work into issues, or filing from a Claude Code on the web (cloud) session.
---

# Filing work

Work for an agent is an issue in the repo it touches (setkernel/hq for cross-repo or infra work), on board 6, labelled `agent-ready`
(never by a seat run: the Lead or Raghav releases what it files; and `owner` when only Raghav can do it), with body headings `## Why`, `## Acceptance criteria` (`- [ ]` items), `## Files likely touched`, `## Risk class` (normal, or owner when it touches an owner path): the Lead releases only an issue that has all four.
Each acceptance item names its proof: a command and its expected result, a screenshot, or a live check.
Cloud sessions (`CLAUDE_CODE_REMOTE=true`) can't run `gh issue` or `gh project`: file with the GitHub tools or `gh api -X POST repos/{o}/{r}/issues` into the intake repository named in the session's environment instructions; never push to the default branch.
