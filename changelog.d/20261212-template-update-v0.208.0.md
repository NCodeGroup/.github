### Added

- The Claude Code commands `/plan-fable <request>` and `/replan-fable N`, which a person starts to plan on Fable
  for the rare plan that needs the deepest thinking, and `.template/Get-PlanState.ps1` prints `protected-paths`, the
  protected paths a branch changes, which `/ship-plan` and `/run-issues-all-in` read for a pull request's
  `Protected paths changed:` list, and `/ship-plan` takes the extra instruction `answered`, which the commands that
  run it give it
  ([NCodeGroup/project-template#1158](https://github.com/NCodeGroup/project-template/issues/1158),
  [NCodeGroup/project-template#1159](https://github.com/NCodeGroup/project-template/issues/1159),
  [ADR-0908](docs/decisions/project-template/0908-a-person-starts-plan-fable-and-replan-fable-to-plan-on-fable.md)).

### Changed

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
