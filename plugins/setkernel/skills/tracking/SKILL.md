---
name: tracking
description: How setkernel tracks work in GitHub issues on board 6. Use when starting, updating or closing work on an issue, setting board status, writing Closes or Refs in a PR body, or when work is blocked on the owner.
---

# Tracking work (mandatory)

Status lives only in GitHub issues on https://github.com/orgs/setkernel/projects/6, never in docs,
READMEs, code comments or dashboards (https://github.com/setkernel/hq/blob/main/docs/tracking.md).
1. Search first (`gh issue list --state all --search "<words>"`, here and in setkernel/hq); reuse an
   issue, never duplicate one. Add a new one: `gh project item-add 6 --owner setkernel --url <url>`.
2. Starting: assign yourself, set board Status to In Progress. As you go: tick checkboxes, comment what changed, with a link; with an
   `allow-test-changes:` line in the body, only comment progress: any body edit, a tick too, voids it. PR body: `Closes setkernel/<repo>#N`
   (`Refs` if partial). Closing without a PR: comment how it was verified. Blocked on the owner: label `owner` (the one mark of it), comment the exact action.
