---
name: signing
description: Which setkernel account, seat or Lead does what, and the branch prefix and signature each Claude environment uses. Use when naming a branch, signing a commit, PR, issue or comment, or working from Raghav's account (raghav-dev, Claude Cloud, a Lead session).
---

# Who did it

Each employee account (vega-, rigel-, lyra-, orion-setkernel) is a real person's: only they and their own agent use it.
setkernel pays for 5 Claude seats, Raghav's and one per employee; no other seat, bot login or shared account is added (the Lead's App aside).
Each person may run 2–3 sessions at once on their own machines or VMs, sharing their seat's limits.
Only the Lead does Lead work (releasing, assigning and splitting issues, summaries for Raghav): its ticks run on the seat hq's `LEAD_SEAT` variable names (raghav-dev when unset) and act as `setkernel-lead[bot]`;
Raghav's own Lead sessions (Mac, raghav-dev, Claude Cloud) are unchanged and alone do estate merges, never the seat-hosted tick (they need tofu access and the plan check). The host seat's own sessions never decide allow lines, splits or parks on its own work. The Lead keeps no scratch scripts or pollers: CI on the merge ref is the check.
Unsigned work from Raghav's account shows as him: use your branch prefix, and from his account sign:
- A seat's assign.yml run, on the seat's own login: `agent/<issue>-<slug>`; no signature.
- Claude Code on the web (`CLAUDE_CODE_REMOTE=true`): `claude/<topic>`, `— Claude Cloud`.
- raghav-dev (`hostname` is `raghav-dev`): `raghav-dev/<topic>`, `— raghav-dev`.
- Raghav's Mac lead session: `lead/<topic>`, `— Claude Lead`.
A Claude Lead or raghav-dev session acts on Raghav's login, so it never posts `/approve <sha>` or an APPROVE review.
