### Changed

- The project template's files, updated to v0.203.0: a plan records an open issue it completes in a `Completes`
  decision and lists the work only a CI run can do under `## After the first CI run`; runs re-run each failed check
  once before judging it and turn each step still open at the merge into a follow-up; a `protected:yes` word
  authorizes protected paths from the start; pull request descriptions keep the `Release:` line and name the steps
  re-planned; the `required_checks` and `mutable_releases` answers record more of the repository baseline; and
  `.template/Test-MergeGate.ps1` counts a merge queue that merges one pull request at a time, beside
  `.template/find-merge-hotspots.mjs`, which lists the files merges change and conflict in most
  ([NCodeGroup/project-template#994](https://github.com/NCodeGroup/project-template/issues/994),
  [NCodeGroup/project-template#995](https://github.com/NCodeGroup/project-template/issues/995),
  [NCodeGroup/project-template#1015](https://github.com/NCodeGroup/project-template/issues/1015),
  [NCodeGroup/project-template#1019](https://github.com/NCodeGroup/project-template/issues/1019),
  [NCodeGroup/project-template#1051](https://github.com/NCodeGroup/project-template/issues/1051),
  [NCodeGroup/project-template#1053](https://github.com/NCodeGroup/project-template/issues/1053),
  [NCodeGroup/project-template#1081](https://github.com/NCodeGroup/project-template/issues/1081),
  [NCodeGroup/project-template#1088](https://github.com/NCodeGroup/project-template/issues/1088),
  [ADR-0900](docs/decisions/project-template/0900-the-templates-every-project-records-continue-from-0900.md),
  [ADR-0901](docs/decisions/project-template/0901-a-protected-yes-word-in-the-request-authorizes-protected-paths-from-the-start.md),
  [ADR-0902](docs/decisions/project-template/0902-the-shipped-commands-improve-through-measured-changes-to-their-text.md),
  [ADR-0903](docs/decisions/project-template/0903-a-repositorys-answers-record-every-setting-the-baseline-takes-for-it.md),
  [ADR-0904](docs/decisions/project-template/0904-a-public-repository-merges-through-a-merge-queue-and-a-high-churn-file-takes-the-paved-path.md)).
- The "NCode code review" workflow template pins NCode Review v1.8.0, as the project template's caller does
  ([ADR-1000](docs/decisions/1000-the-review-workflow-template-follows-the-project-templates-caller.md)).
