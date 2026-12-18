### Added

- Decision records the template ships: an issue whose work waits on an event no GitHub issue tracks opens with a
  `Waits on` callout, and `triage-issues`, `plan-issue`, `decompose-issue` and `run-issues-all-in` read it
  ([NCodeGroup/project-template#1278](https://github.com/NCodeGroup/project-template/issues/1278),
  [NCodeGroup/project-template#1467](https://github.com/NCodeGroup/project-template/issues/1467),
  [ADR-0914](docs/decisions/project-template/0914-an-issue-that-waits-on-an-event-no-issue-tracks-opens-with-a-waits-on-callout.md));
  the evals' federation rule matches the repository's immutable OIDC subject
  ([NCodeGroup/project-template#1190](https://github.com/NCodeGroup/project-template/issues/1190),
  [ADR-0915](docs/decisions/project-template/0915-the-evals-federation-rule-matches-the-repositorys-immutable-oidc-subject.md));
  a public roadmap links a private epic's public issues, never the epic
  ([NCodeGroup/project-template#1407](https://github.com/NCodeGroup/project-template/issues/1407),
  [ADR-0916](docs/decisions/project-template/0916-a-public-roadmap-links-a-private-epics-public-issues-never-the-epic.md));
  a new project's Landing section starts with `merge: auto`
  ([ADR-0913](docs/decisions/project-template/0913-a-new-projects-landing-section-starts-with-merge-auto.md));
  and the default-branch check that Stop the Line is moving to reads a workflow's `push` trigger without a package,
  prints its state and one line per finding, and stops the line where it can't run
  ([NCodeGroup/project-template#1540](https://github.com/NCodeGroup/project-template/issues/1540),
  [ADR-0917](docs/decisions/project-template/0917-the-default-branch-check-reads-workflow-triggers-without-a-package.md),
  [ADR-0918](docs/decisions/project-template/0918-the-default-branch-check-prints-its-state-and-one-line-per-finding.md),
  [ADR-0919](docs/decisions/project-template/0919-a-default-branch-check-that-cant-run-stops-the-line.md)).

### Changed

- The project template's files, updated to v0.213.1: the plan format and `replan-step`, `review-plan-diff`,
  `plan-issue`, `triage-issues`, `ship-plan`, `run-issues`, `run-feedback`, `run-epic` and `address-feedback` take the
  fixes of v0.213.0, and `run-feedback` resolves a landing pull request's threads and turns auto-merge off and on
  once for one the merge queue never took
  ([NCodeGroup/project-template#1503](https://github.com/NCodeGroup/project-template/issues/1503),
  [NCodeGroup/project-template#1517](https://github.com/NCodeGroup/project-template/issues/1517)).
- The code review workflow and its workflow template check out the default branch with its tags, so a review can read
  a release's tree, such as the `changelog.d/` entries, and `docs/decisions/README.md` says how a record superseded
  and amended at once is named
  ([NCodeGroup/project-template#1509](https://github.com/NCodeGroup/project-template/issues/1509),
  [NCodeGroup/project-template#1104](https://github.com/NCodeGroup/project-template/issues/1104)).
