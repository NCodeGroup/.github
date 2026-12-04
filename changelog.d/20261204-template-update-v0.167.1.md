### Changed

- The project template's files, updated to v0.167.1: `/run-epic` asks once, before its first action, whether to run
  one pass or run on autopilot, and gives each answer's cost; on autopilot it runs passes back to back until the epic
  closes or every story left waits on a person, and `mode:pass` or `mode:autopilot` in the request answers up front;
  a Claude Code cloud session's hourly `/run-epic` check-in runs one pass with `mode:pass`; and `/ship-plan` and
  `/run-issues` say that a pull request a renumber or merge step merged the default branch into merges with a merge
  commit or a squash, never by rebasing
  ([NCodeGroup/project-template#776](https://github.com/NCodeGroup/project-template/issues/776),
  [NCodeGroup/project-template#778](https://github.com/NCodeGroup/project-template/issues/778),
  [ADR-0088](docs/decisions/project-template/0088-the-epic-runner-asks-once-whether-to-run-one-pass-or-run-on-autopilot.md),
  [ADR-0089](docs/decisions/project-template/0089-a-pull-request-holding-a-merge-of-the-default-branch-never-lands-by-rebasing.md)).
