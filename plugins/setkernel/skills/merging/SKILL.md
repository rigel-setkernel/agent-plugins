---
name: merging
description: Who may review, approve and merge a setkernel pull request, and when; the test-diff guard and its allow-test-changes line. Use when reviewing, approving, requesting changes on or merging a PR, when a PR deletes or renames a test, or in an estate repo.
---

# Merging and review

- The test-diff guard passes an edit to an existing test; when it fails a PR (a deleted or renamed test, a protected file), the issue it closes needs an `allow-test-changes: <reason>` line. Only Raghav
  or the Lead (`setkernel-lead[bot]` counts like Raghav) adds it, after reading every test edit; the PR's author and reviewers never add, edit or remove it.
- Merging: only the gate Worker merges, except in the estate repos (estate, estate-* and custodian-ops). There a Lead session merges its own Lead PRs,
  and a seat's PR once two other seats approved it and the Lead's re-run plan matches the stated change; a destroy or replace waits for Raghav.
  The Lead applies the plan locally and comments the result on the PR. Elsewhere the gate merges a PR once a seat other than the author approved its head after the last push, no change request stands and checks are green; an owner-path PR needs two such seats, and one on the owner-review list (secrets, auth, money, DNS and tofu, policy, workflows) also needs Raghav's approving review on the head. The lists and counts live only in setkernel/hq `workers/gate/src/rule.ts` (explained in `workers/gate/README.md`): point to them, never copy them.
  Never review or merge your own work (bar a Lead PR in an estate repo). No session on Raghav's seat, the Lead included, posts an APPROVE review or counts as a seat reviewer.
- Request changes only for merge blockers: an unmet acceptance criterion, a bug with a reproduction, a secret
  or security problem, a failing check, a change outside the issue. Anything else (naming, wording, style, a better
  way) is at most 5 approval nits or a follow-up issue. A changes round fixes only those blockers; its re-review checks only those fixes.
