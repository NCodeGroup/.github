### Changed

- The project template's files, updated to v0.173.0: Claude Code keeps no auto memory for this repository, and a
  lesson no change in hand holds goes into an issue in the repository whose files it would change; the workflow
  commands hand work over as one command or one decision; `/plan-issue` and the other planning commands read an
  epic's `Autopilot: epic status` comment and stop on a story a `/run-epic` run holds; `/run-epic` and
  `/run-feedback` read comment and description bodies as one string, which needs PowerShell 7.5 or later; and
  `.template/Test-MergeGate.ps1 -Landing -PullRequest <number>` counts the NCode Review approver's approval of the
  head where its secret can't be read
  ([NCodeGroup/project-template#780](https://github.com/NCodeGroup/project-template/issues/780),
  [NCodeGroup/project-template#781](https://github.com/NCodeGroup/project-template/issues/781),
  [NCodeGroup/project-template#785](https://github.com/NCodeGroup/project-template/issues/785),
  [NCodeGroup/project-template#801](https://github.com/NCodeGroup/project-template/issues/801),
  [NCodeGroup/project-template#806](https://github.com/NCodeGroup/project-template/issues/806),
  [ADR-0090](docs/decisions/project-template/0090-claude-codes-auto-memory-is-off-and-a-lesson-no-change-holds-is-an-issue.md),
  [ADR-0091](docs/decisions/project-template/0091-the-landing-check-counts-the-approvers-approval-of-the-head-where-its-secret-cant-be-read.md)).
