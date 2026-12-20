# 1003. The organization's issue chooser offers no blank issue and links the contribution policy

- **Status:** Accepted
- **Date:** 2026-11-28
- **Deciders:** NCodeGroup's maintainers

## Context

GitHub shows the issue forms and the chooser configuration in this repository's `.github/ISSUE_TEMPLATE/` in every
NCodeGroup repository without a `.github/ISSUE_TEMPLATE/` folder of its own, which is every repository made from the
project template
([ADR-0042](project-template/0042-work-is-planned-as-epics-stories-and-plan-steps-on-a-kanban-flow.md)). Each form
sets its issue type and asks for the sections the Definition of Ready needs; a blank issue has neither.

[ADR-0052](project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md) has
each repository state its contribution policy, and the default `CONTRIBUTING.md` defers to a repository's own
`CONTRIBUTING.md` or `README.md`. The chooser is the page everyone filing an issue on the web sees. Its contact links
are absolute URLs, shared by every repository that uses the configuration.

With `blank_issues_enabled: false`, people with the Write, Maintain or Admin role still see the blank issue, labeled
"Maintainers only", and everyone else sees only the forms and the contact links (GitHub Docs, "Configuring issue
templates for your repository", read on 2026-11-28).

## Decision

The chooser offers no blank issue to people without write access, and links the contribution policy next to the
security policy.

- `config.yml` sets `blank_issues_enabled: false`.
- Its contact links are the security policy, first, and the default `CONTRIBUTING.md`, whose link says that a
  repository's own `CONTRIBUTING.md` or `README.md` takes precedence.
- A repository that needs blank issues, or links of its own, adds its own `.github/ISSUE_TEMPLATE/` folder, which
  takes the place of the organization's forms and configuration.

## Options considered

- **Keep blank issues.** An issue filed blank has no type and none of the sections a plan needs, and the repository's
  policy stays out of sight while an issue is filed.
- **Link each repository's own `CONTRIBUTING.md`.** A contact link takes one absolute URL for every repository that
  uses the configuration.
- **A configuration in each repository, from the project template.** ADR-0042 keeps the issue forms here, and the
  template ships no `.github/ISSUE_TEMPLATE/`.
- **No blank issue, and a link to the default `CONTRIBUTING.md` (chosen).** Every issue filed on the web starts from a
  form, and the link reaches the text that sends a reader to the repository's own policy.

## Consequences

- An issue filed by hand reads like one `/decompose-issue` files.
- Maintainers keep the blank issue in the chooser.
- The link reaches the organization's default, so a repository with a policy of its own states it in its own
  `CONTRIBUTING.md` or `README.md`, as the default asks.
- This repository uses the same chooser.

## References

- [ADR-0042](project-template/0042-work-is-planned-as-epics-stories-and-plan-steps-on-a-kanban-flow.md):
  work is planned as epics, stories and plan steps, on a Kanban flow.
- [ADR-0052](project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md):
  each repository states its contribution policy, and the baseline enforces it.
- [.github/ISSUE_TEMPLATE/config.yml](../../.github/ISSUE_TEMPLATE/config.yml)
- [CONTRIBUTING.md](../../CONTRIBUTING.md)
- [#15](https://github.com/NCodeGroup/.github/issues/15),
  [NCodeGroup/project-template#560](https://github.com/NCodeGroup/project-template/issues/560)
