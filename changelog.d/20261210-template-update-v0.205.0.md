### Changed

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
