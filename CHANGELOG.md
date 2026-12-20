# Changelog

What changes in NCodeGroup's organization defaults: the profile, the default community files and the workflow
templates.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- The "NCode code review" workflow template, under Actions > New workflow in every NCodeGroup repository: the NCode
  Review caller the project template gives its projects, for a repository that isn't made from the template, with the
  one-time setup in its header. A weekly check keeps one issue labeled `workflow-template` open while it differs from
  the template's caller (ADR-1000).
- The default `CONTRIBUTING.md` says how NCode Review reviews and approves a pull request where a repository runs it.
- Default issue forms for every NCodeGroup repository without a `.github/ISSUE_TEMPLATE/` folder of its own: Epic
  (Goal, Design, Stories), and Story, Task and Bug (Part of, What, Not in this issue, Depends on), each setting its
  issue type, so an issue filed by hand reads like one `/decompose-issue` files. Blank issues stay available, and the
  chooser links the security policy for vulnerabilities.
- The default `GOVERNANCE.md` names repositories by one rule: a .NET repository for its root namespace without the
  leading `NCode.`, such as `Buffers`, and every other repository in lowercase kebab case (ADR-1001).
- A default pull request template, `.github/pull_request_template.md`, for every NCodeGroup repository without one of
  its own: it asks what changes and why, the build and test commands run, the tools that helped, AI agents included,
  and the issue the pull request closes, and says how to sign off commits where a repository asks for a DCO sign-off.
  The default `CONTRIBUTING.md` points to it ([#14](https://github.com/NCodeGroup/.github/issues/14),
  [ADR-0053](docs/decisions/project-template/0053-an-open-repository-asks-outside-contributors-to-sign-off-their-commits.md)).
- A monthly workflow, `.github/workflows/interaction-limits.yml`, renews the interaction limit `collaborators_only` for
  six months on every public NCodeGroup repository, archived ones and forks aside, whose `contribution-policy` property
  is `maintainers`, has no value or has one other than `open` and `curated`. It prints each repository's new expiry and
  fails when a renewal fails. It runs as an organization-owned GitHub App with repository administration write alone,
  whose key is a secret of the `interaction-limits` environment
  ([#16](https://github.com/NCodeGroup/.github/issues/16),
  [ADR-0052](docs/decisions/project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md),
  [ADR-1002](docs/decisions/1002-the-interaction-limit-renewal-reads-each-repositorys-contribution-policy-property.md)).
- The default `SECURITY.md` says how to verify a release of an NCodeGroup repository, with `gh release verify` and
  `gh release verify-asset`.
- `/run-epic #<number>`, from the project template updated to v0.156.0, takes an epic in this repository from open
  to closed, one pass per run: it advances each story by at most one action through `/run-issues-all-in`,
  `/run-feedback`, `/ship-plan` and `/finish-plan`, edits one status comment on the epic, and under `merge: person`
  stops each story at the merge recommendation
  ([NCodeGroup/project-template#657](https://github.com/NCodeGroup/project-template/issues/657)).
- `/run-epic <owner/repo>#<number>`, from the project template updated to v0.158.0, runs an epic in another
  repository, such as a planning repository, across the repositories its Repositories callout names, and holds a
  story until its blocker's release, container images included, is published
  ([NCodeGroup/project-template#658](https://github.com/NCodeGroup/project-template/issues/658),
  [NCodeGroup/project-template#705](https://github.com/NCodeGroup/project-template/issues/705),
  [ADR-0070](docs/decisions/project-template/0070-a-story-blocked-by-a-release-starts-once-the-release-is-published.md),
  [ADR-0072](docs/decisions/project-template/0072-a-story-blocked-by-an-image-release-starts-once-the-registry-lists-its-digest.md)).
- The Claude Code commands `/plan-fable <request>` and `/replan-fable N`, which a person starts to plan on Fable
  for the rare plan that needs the deepest thinking, and `.template/Get-PlanState.ps1` prints `protected-paths`, the
  protected paths a branch changes, which `/ship-plan` and `/run-issues-all-in` read for a pull request's
  `Protected paths changed:` list, and `/ship-plan` takes the extra instruction `answered`, which the commands that
  run it give it
  ([NCodeGroup/project-template#1158](https://github.com/NCodeGroup/project-template/issues/1158),
  [NCodeGroup/project-template#1159](https://github.com/NCodeGroup/project-template/issues/1159),
  [ADR-0908](docs/decisions/project-template/0908-a-person-starts-plan-fable-and-replan-fable-to-plan-on-fable.md)).
- `.template/Get-PlanState.ps1 -ProtectedPathsList` prints only the Markdown list of the protected paths a branch
  changes, which `/ship-plan` copies under a pull request's `Protected paths changed:` line and follows with a
  request's authorization on a line of its own
  ([NCodeGroup/project-template#1182](https://github.com/NCodeGroup/project-template/issues/1182)).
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

- The default `CONTRIBUTING.md` says outside contributions are by invitation unless a repository's own
  `CONTRIBUTING.md` or `README.md` says otherwise, names the three contribution policies, welcomes issue reports where a
  repository takes them, and offers `good first issue` tasks only in an `open` repository. The default `GOVERNANCE.md`
  says a contributor opens issues and pull requests, and comments, where a repository takes them
  ([#13](https://github.com/NCodeGroup/.github/issues/13),
  [ADR-0052](docs/decisions/project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md)).
- The default issue chooser offers no blank issue to people without write access, so an issue starts from a form, and
  links the default `CONTRIBUTING.md`, which defers to each repository's own contribution policy, next to the security
  policy ([#15](https://github.com/NCodeGroup/.github/issues/15),
  [ADR-1003](docs/decisions/1003-the-organizations-issue-chooser-offers-no-blank-issue-and-links-the-contribution-policy.md)).
- The organization profile names the coordination repository `Coordination` and links
  `https://github.com/NCodeGroup/Coordination`, its name under ADR-1001
  ([NCodeGroup/Coordination#56](https://github.com/NCodeGroup/Coordination/issues/56),
  [ADR-1001](docs/decisions/1001-a-dotnet-repository-is-named-for-its-root-namespace-and-every-other-repository-in-lowercase.md)).
- The `Merge gate` workflow names `tools/Set-RepositoryBaseline.ps1 -Repo NCodeGroup/.github` alone as the fix for a
  required check the default branch doesn't require: the project template's `.template/Test-MergeGate.ps1`, updated
  to v0.154.0, has the baseline require each check the default branch's `.copier-answers.yml` implies
  ([ADR-0068](docs/decisions/project-template/0068-a-repositorys-answers-are-its-manifest-and-the-baseline-needs-only-its-name.md)).
- The project template's files, updated to v0.154.1, wrap their comment lines at 120 columns, and
  `docs/best-practices-criteria.md` links `SECURITY.md`, `GOVERNANCE.md` and `docs/assurance-case.md` without a
  heading anchor ([NCodeGroup/project-template#678](https://github.com/NCodeGroup/project-template/issues/678),
  [NCodeGroup/project-template#674](https://github.com/NCodeGroup/project-template/issues/674)).
- The project template's files, updated to v0.154.5, explain the CodeQL workflow's dot-folder filter as the
  template does, and the code review workflow drops its expired cooldown note for NCode Review v1.7.0
  ([NCodeGroup/project-template#671](https://github.com/NCodeGroup/project-template/issues/671),
  [NCodeGroup/project-template#644](https://github.com/NCodeGroup/project-template/issues/644)).
- The project template's agent workflow, updated to v0.156.0, opens each merge recommendation with
  `Autopilot: ready to merge at <sha>.`, and `/plan-template-update` and `/ship-plan` judge every open follow-up
  issue against a template update, so its pull request closes each one the update completes
  ([NCodeGroup/project-template#657](https://github.com/NCodeGroup/project-template/issues/657),
  [NCodeGroup/project-template#698](https://github.com/NCodeGroup/project-template/issues/698)).
- `AGENTS.md`'s Landing section, from the project template updated to v0.158.0, says `tag-release.yml` starts
  `publish-image.yml` where a repository builds a container image, and the default `SECURITY.md` says a repository's
  own `SECURITY.md` says how to verify its container images
  ([NCodeGroup/project-template#706](https://github.com/NCodeGroup/project-template/issues/706),
  [ADR-0071](docs/decisions/project-template/0071-a-release-publishes-its-container-image-to-the-github-container-registry.md)).
- The project template's files, updated to v0.162.0: where a repository tags releases, `tag-release.yml` also runs
  every hour to find a release whose push event GitHub dropped, though not here, where `AGENTS.md` says
  `release: none`; `code-review-auto-merge.yml` turns auto-merge on for an NCode Review pin bump only where the target
  branch's rules require a status check; the agent workflow stops the line when a workflow that a merge commit's push
  should start never runs on it within two hours; and a dependent issue it files starts once its blocker's release is
  published
  ([NCodeGroup/project-template#710](https://github.com/NCodeGroup/project-template/issues/710),
  [NCodeGroup/project-template#731](https://github.com/NCodeGroup/project-template/issues/731),
  [NCodeGroup/project-template#737](https://github.com/NCodeGroup/project-template/issues/737),
  [NCodeGroup/project-template#739](https://github.com/NCodeGroup/project-template/issues/739),
  [ADR-0080](docs/decisions/project-template/0080-a-push-workflow-that-doesnt-run-on-a-merge-commit-stops-the-line.md)).
- The default `SECURITY.md` says a repository's own `SECURITY.md` says how to verify its Helm charts too, where it
  publishes them ([NCodeGroup/project-template#719](https://github.com/NCodeGroup/project-template/issues/719),
  [ADR-0076](docs/decisions/project-template/0076-a-release-publishes-each-helm-chart-after-its-images.md)).
- The project template's files, updated to v0.165.0: each later plan writes its changelog entries to a file of its
  own in `changelog.d/` instead of editing this file, so plans that run at the same time don't conflict on it, though
  nothing folds those files into this changelog yet in a repository that tags no releases, as this one doesn't; and
  `AGENTS.md`'s Landing section says that a workflow whose `push` trigger takes a merge commit and that has no run on
  it two hours after the commit landed stops the line, as a failed run does
  ([NCodeGroup/project-template#744](https://github.com/NCodeGroup/project-template/issues/744),
  [NCodeGroup/project-template#746](https://github.com/NCodeGroup/project-template/issues/746),
  [NCodeGroup/project-template#771](https://github.com/NCodeGroup/project-template/issues/771),
  [ADR-0080](docs/decisions/project-template/0080-a-push-workflow-that-doesnt-run-on-a-merge-commit-stops-the-line.md),
  [ADR-0081](docs/decisions/project-template/0081-changelog-entries-are-a-file-per-plan-and-the-merge-settles-the-version.md)).
- The default `CONTRIBUTING.md` says that a repository with a `changelog.d/README.md` writes a change's changelog
  entries to a file of its own in `changelog.d/` instead of editing `CHANGELOG.md`
  ([ADR-0081](docs/decisions/project-template/0081-changelog-entries-are-a-file-per-plan-and-the-merge-settles-the-version.md)).
- The project template's files, updated to v0.166.0: in this repository, which tags no releases,
  `.template/Publish-Release.ps1 -Fold` writes each entry file in `changelog.d/` into this changelog's
  `## [Unreleased]` and deletes it, so a template update's plan folds them; `-Notes <version> -OutFile <file>` writes
  a release's notes; `changelog.d/README.md` says how to release by hand; and the comments above the visibility
  step in the template's workflows say where a project lists its own copies of that step
  ([NCodeGroup/project-template#771](https://github.com/NCodeGroup/project-template/issues/771),
  [NCodeGroup/project-template#772](https://github.com/NCodeGroup/project-template/issues/772),
  [NCodeGroup/project-template#773](https://github.com/NCodeGroup/project-template/issues/773),
  [NCodeGroup/project-template#774](https://github.com/NCodeGroup/project-template/issues/774),
  [ADR-0087](docs/decisions/project-template/0087-notes-come-from-publish-release-and-release-none-folds-every-entry-file.md)).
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
- The project template's files, updated to v0.191.0: planning and re-planning run on Opus and every other stage on
  Sonnet, with Copilot agents that run a stage on its model, which `AGENTS.md` names; runs watch the pull requests
  they open and fix what holds them back, and `/run-issues` and `/run-epic` take a `parallel:<n>` word; a follow-up
  only a person can do is filed with the `needs-person` label and kept out of every run's queue; the state script
  prints `releasing`; a plan names its changelog entry file with the day it is written, which `AGENTS.md`'s
  `changelog` key describes; and the decision records' writing rules name a pinned version by the file that pins it
  ([#41](https://github.com/NCodeGroup/.github/issues/41),
  [NCodeGroup/project-template#897](https://github.com/NCodeGroup/project-template/issues/897),
  [NCodeGroup/project-template#907](https://github.com/NCodeGroup/project-template/issues/907),
  [NCodeGroup/project-template#916](https://github.com/NCodeGroup/project-template/issues/916),
  [NCodeGroup/project-template#925](https://github.com/NCodeGroup/project-template/issues/925),
  [NCodeGroup/project-template#926](https://github.com/NCodeGroup/project-template/issues/926),
  [NCodeGroup/project-template#927](https://github.com/NCodeGroup/project-template/issues/927),
  [NCodeGroup/project-template#930](https://github.com/NCodeGroup/project-template/issues/930),
  [ADR-0096](docs/decisions/project-template/0096-a-regenerated-copy-counts-as-its-source-and-a-filter-run-stops-on-its-own-protected-paths.md),
  [ADR-0097](docs/decisions/project-template/0097-planning-runs-on-opus-and-every-other-stage-on-sonnet.md),
  [ADR-0098](docs/decisions/project-template/0098-runs-watch-their-pull-requests-fix-what-blocks-them-and-run-independent-work-side-by-side.md),
  [ADR-0099](docs/decisions/project-template/0099-epic-workers-reach-their-storys-repositories-and-person-only-work-stays-off-the-epic.md)).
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
- The project template's files, updated to v0.205.0: a Copilot session whose subagent tool can't start the
  repository's custom agents runs each stage of the coordinating commands on a general-purpose subagent;
  `/ship-plan` waits for a release workflow run still going on the merge commit before it tags or publishes;
  `/address-feedback` answers a review bot's finding that asks for no change `Autopilot: not changed` and names the
  earlier commit that fixed an item; the planning commands bring a plan branch up to the default branch before they
  read code and before they write `PLAN.md`; `/plan-issue` checks whether an issue's work has already landed;
  `/run-issues` waits for NCode Review's review of the head; `.template/check-markdown.mjs` skips a fenced block
  indented under a list item; and `.template/Test-MergeGate.ps1` reads a `required_checks` answer that Copier folds
  onto a second line
  ([NCodeGroup/project-template#1110](https://github.com/NCodeGroup/project-template/issues/1110),
  [NCodeGroup/project-template#1077](https://github.com/NCodeGroup/project-template/issues/1077),
  [NCodeGroup/project-template#1143](https://github.com/NCodeGroup/project-template/issues/1143),
  [NCodeGroup/project-template#1114](https://github.com/NCodeGroup/project-template/issues/1114),
  [NCodeGroup/project-template#1125](https://github.com/NCodeGroup/project-template/issues/1125),
  [NCodeGroup/project-template#1091](https://github.com/NCodeGroup/project-template/issues/1091),
  [NCodeGroup/project-template#1094](https://github.com/NCodeGroup/project-template/issues/1094),
  [NCodeGroup/project-template#1105](https://github.com/NCodeGroup/project-template/issues/1105),
  [NCodeGroup/project-template#1136](https://github.com/NCodeGroup/project-template/issues/1136),
  [ADR-0905](docs/decisions/project-template/0905-the-evals-sign-in-to-claude-through-workload-identity-federation.md)).
- The project template's files, updated to v0.208.0: each Copilot skill that is longer than one read is split into
  its `SKILL.md` and parts in a `references/` folder of its own, each file within 16,000 bytes; `/replan-step` reads
  `PLAN.md` itself and tries a step that gives code or a fixed text in a clone before it hands the step off;
  `/review-plan-diff` runs the generator only while no suite runs and every command the Review checklist names;
  `/run-issues` and `/address-feedback` judge a finding about how a command behaves by running it on a fixture;
  `/plan-issue` acts only on the comments of the run's own login or an owner, member or collaborator;
  `/decompose-issue` gives a story in its private epic's own repository a `Part of` line; `/analyze-decision`
  changes the records the new one supersedes or amends; `/triage-issues` reads the code from the default branch's
  `origin` ref; `/replan-step` writes a fix step a coordinator queued as no re-plan; and `/run-epic` counts a
  blocker's release whose publication failed as published once a later release holds its commit
  ([NCodeGroup/project-template#1192](https://github.com/NCodeGroup/project-template/issues/1192),
  [NCodeGroup/project-template#1156](https://github.com/NCodeGroup/project-template/issues/1156),
  [NCodeGroup/project-template#1168](https://github.com/NCodeGroup/project-template/issues/1168),
  [NCodeGroup/project-template#1154](https://github.com/NCodeGroup/project-template/issues/1154),
  [NCodeGroup/project-template#1160](https://github.com/NCodeGroup/project-template/issues/1160),
  [NCodeGroup/project-template#1153](https://github.com/NCodeGroup/project-template/issues/1153),
  [NCodeGroup/project-template#1146](https://github.com/NCodeGroup/project-template/issues/1146),
  [NCodeGroup/project-template#1145](https://github.com/NCodeGroup/project-template/issues/1145),
  [NCodeGroup/project-template#1152](https://github.com/NCodeGroup/project-template/issues/1152),
  [NCodeGroup/project-template#1149](https://github.com/NCodeGroup/project-template/issues/1149),
  [NCodeGroup/project-template#1167](https://github.com/NCodeGroup/project-template/issues/1167),
  [ADR-0906](docs/decisions/project-template/0906-a-shipped-skill-longer-than-one-read-is-split-into-parts-in-its-own-folder.md),
  [ADR-0907](docs/decisions/project-template/0907-a-split-skills-files-keep-within-a-read-limit-and-a-split-proves-its-text-unchanged.md)).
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

### Fixed

- The organization profile's security policy link opens the default `SECURITY.md` instead of a missing page.
- The `Merge gate` workflow no longer fails on every run with `Pass -Repository <owner/name>.`: the project
  template's `.template/Test-MergeGate.ps1`, updated to v0.153.3, takes a repository whose name starts with a dot,
  such as `.github` ([NCodeGroup/project-template#680](https://github.com/NCodeGroup/project-template/issues/680)).
- The project template's agent workflow, updated to v0.154.5, recommends the merge of a pull request whose first
  review has no finding, reads a pull request merged after Update branch as landed, and keeps each update's Copier
  clone in a folder of its own, so updates running at once no longer fail
  ([NCodeGroup/project-template#688](https://github.com/NCodeGroup/project-template/issues/688),
  [NCodeGroup/project-template#694](https://github.com/NCodeGroup/project-template/issues/694),
  [NCodeGroup/project-template#687](https://github.com/NCodeGroup/project-template/issues/687)).
- The project template's agent workflow, updated to v0.156.1, leaves Dependabot's update jobs out of Stop the Line,
  so a failed one no longer holds back a merge recommendation, and `/plan-template-update` takes the hunk an open
  follow-up asks for in a project-owned file once the reason an earlier update deferred it has passed
  ([NCodeGroup/project-template#702](https://github.com/NCodeGroup/project-template/issues/702),
  [NCodeGroup/project-template#701](https://github.com/NCodeGroup/project-template/issues/701),
  [ADR-0069](docs/decisions/project-template/0069-a-dependabot-update-job-doesnt-stop-the-line.md)).
- The CodeQL workflow, from the project template updated to v0.165.0, skips its jobs in a merge queue, so a queue
  that merges before CodeQL's upload no longer leaves a failed run on the merge commit
  ([NCodeGroup/project-template#764](https://github.com/NCodeGroup/project-template/issues/764),
  [ADR-0084](docs/decisions/project-template/0084-a-merge-queues-codeql-run-analyzes-nothing.md)).
