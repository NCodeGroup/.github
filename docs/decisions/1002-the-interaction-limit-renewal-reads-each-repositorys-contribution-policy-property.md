# 1002. The interaction limit renewal reads each repository's contribution-policy property

- **Status:** Accepted
- **Date:** 2026-11-28
- **Deciders:** NCodeGroup's maintainers

## Context

[ADR-0052](project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md),
decision 7, sets a monthly workflow that renews a closed repository's interaction limit, and the organization-owned
GitHub App that signs it. It leaves to this repository which repositories the workflow reads and how it fails.

The `contributions` answer decides a repository's policy, and the baseline mirrors it into the `contribution-policy`
custom property. The app holds Administration: write and nothing else. Metadata: read covers the organization's
repository list and the property values, while the answers file needs Contents (GitHub Docs, "Permissions required for
GitHub Apps", read on 2026-11-28).

Interaction limits apply to public repositories. An organization's own limit makes a repository's `PUT` answer 409.

## Decision

The renewal reads every public repository that is neither archived nor a fork, and takes its policy from its
`contribution-policy` property alone.

- It renews `collaborators_only` for `six_months` where the value is `maintainers`, missing, or not one of `open`,
  `curated` and `maintainers`, and leaves `open` and `curated` alone.
- A property it can't read, a refused renewal, or an answer without the limit and its expiry fails that repository. The
  run tries the rest, then fails.
- It runs at 06:23 UTC on the first of each month and on demand.

## Options considered

- **The property alone (chosen).** The app needs no permission beyond Administration, and the baseline keeps the
  property in step with the answer.
- **Read the answers file first, as the baseline does.** Needs Contents, and the mirror makes it redundant.
- **Renew only `maintainers` values.** A repository with no value, which ADR-0052 decision 4 closes, would lapse.
- **An organization-level limit.** Closes `open` and `curated` repositories too.
- **Skip what can't be read.** A limit could lapse unseen.

## Consequences

- A repository joins by its property, and a new one joins once the app is installed on all repositories.
- A repository moved to `curated` or `open` keeps its last limit until it expires, unless an owner removes it.
- GitHub disables a public repository's scheduled workflow after 60 days without activity (GitHub Docs, "Events that
  trigger workflows", read on 2026-11-28). Re-enable it from the Actions tab; the baseline's own runs renew the limits
  too.

## References

- [ADR-0052](project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md):
  each repository states its contribution policy, and the baseline enforces it.
- [.github/workflows/interaction-limits.yml](../../.github/workflows/interaction-limits.yml)
- [tools/Update-InteractionLimit.ps1](../../tools/Update-InteractionLimit.ps1)
- [#16](https://github.com/NCodeGroup/.github/issues/16)
