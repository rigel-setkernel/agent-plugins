---
name: version-holds
description: setkernel's org version holds and how to respect them. Use before adding or raising a dependency, a lockfile entry, a Node or runtime version (.nvmrc, engines, actions/setup-node), a Docker image or the runner image.
---

# Version holds

1. Read the holds: the session context lists them under "Version holds (setkernel org policy)"; the source is
   https://github.com/setkernel/agent-plugins/blob/main/policy/versions.json.
2. Never raise a held dependency past its hold anywhere: package.json and lockfiles, `.nvmrc`, `engines`,
   `actions/setup-node`, Docker images, the runner image. A transitive upgrade that crosses a hold counts too.
3. A hold changes only when Raghav updates the source. To propose lifting one, open an issue in setkernel/hq
   (the `filing` skill), saying what the hold's "lifts when" condition now shows.
4. No Dependabot (2026-12-11): raise a dependency on purpose, in one PR.
