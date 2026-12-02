# Security Policy

This is the default policy for every NCodeGroup repository that doesn't have a `SECURITY.md` of its own. A repository's
own file, such as the one in `NCodeGroup/Identity`, takes precedence.

## Reporting a vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Report privately through GitHub's private vulnerability reporting: open the affected repository's **Security** tab and
choose **Report a vulnerability**. Include a description, the affected package and version, steps to reproduce, and the
impact. You will get an acknowledgement, and we will coordinate a fix and a disclosure timeline with you.

Please give us a reasonable window to release a fix before any public disclosure.

## Supported versions

Only the latest published version of a package is supported, unless the repository's own policy says otherwise.

## Verify a release

Where an NCodeGroup repository's releases are immutable, as the project template's repository baseline sets them, a
published release's tag and files can't change, and GitHub signs an attestation of them.
`gh release verify <tag> --repo NCodeGroup/<repository>` checks a release's attestation, and
`gh release verify-asset <tag> <file> --repo NCodeGroup/<repository>` checks a file downloaded from it. A repository's
own `SECURITY.md` says how to verify its signed tags, packages, container images and Helm charts, where it has them.
