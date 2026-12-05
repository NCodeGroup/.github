# .github

NCodeGroup's organization profile, default community files and workflow templates. GitHub uses each default in every
NCodeGroup repository that has none of its own; a repository's own file, or its own `.github/ISSUE_TEMPLATE/` folder,
takes precedence.

This repository is public for transparency and doesn't take outside contributions: only its collaborators open issues and pull requests.

| Default | Files |
| --- | --- |
| Organization profile | [profile/README.md](profile/README.md) |
| Security policy | [SECURITY.md](SECURITY.md) |
| Contributing guide | [CONTRIBUTING.md](CONTRIBUTING.md) |
| Code of conduct | [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |
| Governance | [GOVERNANCE.md](GOVERNANCE.md) |
| Issue forms | [.github/ISSUE_TEMPLATE/](.github/ISSUE_TEMPLATE/): Epic, Story, Task and Bug, each setting its issue type and asking for the sections the project template's Definition of Ready needs ([ADR-0042](docs/decisions/project-template/0042-work-is-planned-as-epics-stories-and-plan-steps-on-a-kanban-flow.md)); the chooser offers no blank issue to people without write access, and links the security policy and the contribution policy ([ADR-1003](docs/decisions/1003-the-organizations-issue-chooser-offers-no-blank-issue-and-links-the-contribution-policy.md)) |
| Pull request template | [.github/pull_request_template.md](.github/pull_request_template.md): asks what changes and why, the build and test commands run, the tools that helped, AI agents included, a DCO sign-off only where a repository asks for one, and the issue it closes |
| Workflow templates | [workflow-templates/](workflow-templates/README.md): NCode code review |

## Interaction limit renewal

A repository's interaction limit lasts six months at most, so the NCodeGroup repositories that take no outside
contributions stay closed only while someone renews it. The workflow
[.github/workflows/interaction-limits.yml](.github/workflows/interaction-limits.yml) renews the limit `collaborators_only`
for six months on every public NCodeGroup repository, archived ones and forks aside, whose `contribution-policy` custom
property makes it closed: `maintainers`, no value, or a value other than `open` and `curated`. It runs at 06:23 UTC on the
first of each month and on demand, and prints each repository's new expiry. It fails when a repository's property can't be
read or its renewal is refused, after trying every repository. It authenticates as an organization-owned GitHub App whose
token can do nothing else
([ADR-0052](docs/decisions/project-template/0052-each-repository-states-its-contribution-policy-and-the-baseline-enforces-it.md),
[ADR-1002](docs/decisions/1002-the-interaction-limit-renewal-reads-each-repositorys-contribution-policy-property.md)).

It needs a one-time setup by an organization owner:

1. Create a GitHub App owned by NCodeGroup. Give it the repository permission Administration: Read and write and no
   other, no webhook, and make it installable only on this account. Install it on all repositories, so a new repository
   joins by its property.
2. In this repository, create the environment `interaction-limits`, with deployment branches limited to the default
   branch.
3. Give the environment the variable `INTERACTION_LIMITS_CLIENT_ID`, the app's client ID, and the secret
   `INTERACTION_LIMITS_PRIVATE_KEY`, a private key generated for the app.
4. Run the workflow from Actions > Interaction limits > Run workflow, and check that it lists each repository's new
   expiry.

`./tools/Update-InteractionLimit.ps1` runs the same renewal from a shell whose `gh` is signed in as an owner, and
[tests/Test-InteractionLimit.ps1](tests/Test-InteractionLimit.ps1) tests it.

## Development

The quickest way to start is the dev container: open the repository in a GitHub Codespace, or in VS Code with the Dev
Containers extension, and [.devcontainer/devcontainer.json](.devcontainer/devcontainer.json) installs PowerShell 7, so
the commands above run as they are. Without it, install Git and PowerShell 7.6 or later. Run every command from the
repository root in PowerShell 7.6 or later; `./tests/Test-InteractionLimit.ps1` runs the tests.
