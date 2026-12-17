### Added

- `.template/Get-PlanState.ps1 -ProtectedPathsList` prints only the Markdown list of the protected paths a branch
  changes, which `/ship-plan` copies under a pull request's `Protected paths changed:` line and follows with a
  request's authorization on a line of its own
  ([NCodeGroup/project-template#1182](https://github.com/NCodeGroup/project-template/issues/1182)).

### Changed

- The project template's files, updated to v0.212.0: `/plan-fable` and `/replan-fable` work from a session on any
  model; `/run-issues` and `/address-feedback` check a review finding's claim about a command only with a command
  the repository defines, run in a scratch folder; `/run-issues` runs a fix step that `/review-plan-diff` wrote in
  full as written; `/ship-plan` files a plan's follow-ups only once the plan has landed and links one under its
  epic only where the epic's callout allows; `/run-issues`, `/run-issues-all-in` and `/run-feedback` recommend, and
  under `merge: auto` land, a pull request whose plan names in its Goal each failed run it fixes; and the plan
  format and the planning, review and feedback commands take in the fixes of the releases since v0.208.0
  ([NCodeGroup/project-template#1259](https://github.com/NCodeGroup/project-template/issues/1259),
  [NCodeGroup/project-template#1223](https://github.com/NCodeGroup/project-template/issues/1223),
  [NCodeGroup/project-template#1254](https://github.com/NCodeGroup/project-template/issues/1254),
  [NCodeGroup/project-template#1253](https://github.com/NCodeGroup/project-template/issues/1253),
  [NCodeGroup/project-template#1366](https://github.com/NCodeGroup/project-template/issues/1366),
  [ADR-0909](docs/decisions/project-template/0909-a-session-on-any-model-starts-plan-fable-which-hands-the-planning-to-a-subagent-on-fable.md),
  [ADR-0912](docs/decisions/project-template/0912-a-pull-request-whose-plan-fixes-the-failed-runs-lands-while-the-line-is-stopped.md)).
- `AGENTS.md`'s Landing description names that exception, the decision record template says that a record's date is
  the UTC day it is written, and the template and `docs/decisions/README.md` both say that a record several later
  records amend keeps each number in its status note
  ([NCodeGroup/project-template#1382](https://github.com/NCodeGroup/project-template/issues/1382),
  [NCodeGroup/project-template#1446](https://github.com/NCodeGroup/project-template/issues/1446)).
