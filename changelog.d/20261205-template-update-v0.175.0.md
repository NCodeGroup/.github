### Changed

- The project template's files, updated to v0.175.0: every workflow command and prompt except `execute-step`, and
  the planner, reviewer and orchestrator agents, end by filing what their run taught as issues, a problem with the
  template's text in the repository the Landing section's new `template-feedback` line names and a lesson about this
  repository where `follow-ups` sends it; a plan's follow-up whose files are in another repository is filed there;
  `/plan-template-update` records each template version it takes and `/ship-plan` lists them in the pull request;
  `/run-epic` skips a story another session planned; and the docs name PowerShell 7.6 or later, which the template's
  scripts need
  ([NCodeGroup/project-template#809](https://github.com/NCodeGroup/project-template/issues/809),
  [NCodeGroup/project-template#812](https://github.com/NCodeGroup/project-template/issues/812),
  [NCodeGroup/project-template#813](https://github.com/NCodeGroup/project-template/issues/813),
  [NCodeGroup/project-template#816](https://github.com/NCodeGroup/project-template/issues/816),
  [ADR-0092](docs/decisions/project-template/0092-every-command-files-the-problems-and-lessons-of-its-run-as-issues.md),
  [ADR-0093](docs/decisions/project-template/0093-a-follow-up-is-filed-in-the-repository-whose-files-it-changes.md)).
