### Changed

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
