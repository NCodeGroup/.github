### Changed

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
