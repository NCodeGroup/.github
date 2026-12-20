### Added

- The project template's scripts: `.template/check-default-branch.mjs`, which Stop the Line runs to check the default
  branch's newest commit and each workflow that should have run on it; `.template/apply-plan-step.mjs`, which a
  plan's dry run uses to apply a step as an executor reads it; `.template/read-skill.mjs`; and
  `.template/template-owned.txt`, which each update writes to list the files the template owns
  ([NCodeGroup/project-template#1541](https://github.com/NCodeGroup/project-template/issues/1541),
  [NCodeGroup/project-template#1308](https://github.com/NCodeGroup/project-template/issues/1308),
  [NCodeGroup/project-template#1257](https://github.com/NCodeGroup/project-template/issues/1257),
  [NCodeGroup/project-template#1246](https://github.com/NCodeGroup/project-template/issues/1246),
  [ADR-0918](docs/decisions/project-template/0918-the-default-branch-check-prints-its-state-and-one-line-per-finding.md)).
- Decision records the template ships: an outside plan, whose files all lie in one other repository, commits in that
  repository's clone and lands through a draft pull request; the baseline gives an owner's default-branch ruleset
  the merge queue; `plan-fable` sizes the work before Fable designs it; the state script names its computed line
  `in-pre-release`; and a dev container's base names its own Ubuntu release
  ([ADR-0920](docs/decisions/project-template/0920-an-outside-plan-commits-in-its-targets-clone-and-lands-through-a-draft-pull-request.md),
  [ADR-0921](docs/decisions/project-template/0921-the-baseline-gives-a-ruleset-of-the-owners-the-merge-gates-queue-merging-as-that-ruleset-allows.md),
  [ADR-0922](docs/decisions/project-template/0922-plan-fable-sizes-the-work-before-fable-designs-it-and-keeps-a-stopped-runs-design-on-the-issue.md),
  [ADR-0923](docs/decisions/project-template/0923-the-state-script-names-its-computed-pre-release-line-in-pre-release.md),
  [ADR-0924](docs/decisions/project-template/0924-a-dev-containers-base-names-its-own-ubuntu-release-never-the-runners.md)).

### Changed

- The project template's files, updated to v0.227.0: the commands, skills and agents take the template's fixes,
  including Stop the Line's check of the default branch, planning and shipping of an outside plan, and the plan
  format's new rules; the state script prints `in-pre-release: yes` or `no` in place of `pre-release:`; and
  `.template/check-markdown.mjs` fails a list item that only links a decision record
  ([NCodeGroup/project-template#1559](https://github.com/NCodeGroup/project-template/issues/1559),
  [NCodeGroup/project-template#1287](https://github.com/NCodeGroup/project-template/issues/1287)).
- The list items of decision records 1002 and 1003 that only linked a record give its title, and the dev
  container's Dockerfile comment names the template's rule on the Ubuntu release
  ([ADR-0924](docs/decisions/project-template/0924-a-dev-containers-base-names-its-own-ubuntu-release-never-the-runners.md)).
