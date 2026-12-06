### Changed

- The project template's files, updated to v0.181.0: a template update's plan writes its changelog entries right
  before its gate, and a step that changes no file says `- Files: none`, so `/orchestrate-plan` and the step runner
  run its check with no commit; every `gh api` path that holds `{owner}` and `{repo}` is quoted for PowerShell;
  `/run-issues`, `/run-issues-all-in` and `/run-feedback` recommend no merge until every check run on the pull
  request's head has passed; `/triage-issues` judges an issue whose change already landed `done`; a
  `/run-issues-all-in` filter run takes the maintainer's word as authorizing protected paths; and a decision record
  sets the stack of a web frontend
  ([NCodeGroup/project-template#821](https://github.com/NCodeGroup/project-template/issues/821),
  [NCodeGroup/project-template#822](https://github.com/NCodeGroup/project-template/issues/822),
  [NCodeGroup/project-template#834](https://github.com/NCodeGroup/project-template/issues/834),
  [NCodeGroup/project-template#837](https://github.com/NCodeGroup/project-template/issues/837),
  [NCodeGroup/project-template#840](https://github.com/NCodeGroup/project-template/issues/840),
  [NCodeGroup/project-template#846](https://github.com/NCodeGroup/project-template/issues/846),
  [NCodeGroup/project-template#847](https://github.com/NCodeGroup/project-template/issues/847),
  [NCodeGroup/project-template#862](https://github.com/NCodeGroup/project-template/issues/862),
  [ADR-0094](docs/decisions/project-template/0094-a-maintainers-word-in-the-session-authorizes-protected-paths-in-a-filter-run.md),
  [ADR-0095](docs/decisions/project-template/0095-a-web-frontend-uses-typescript-react-and-mui-and-a-documentation-site-uses-starlight.md)).
