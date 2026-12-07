# ig-ee-spd

This is FHIR IG for Service Provider Directory

Continuous build is here: https://build.fhir.org/ig/TEHIK-EE/ig-ee-spd/ 

The look of the IG (logo, colours, header) comes from [ig-template](https://github.com/TEHIK-EE/ig-template), set by `template` in [ig.ini](ig.ini).

## Releasing

The CI build (build.fhir.org) is only a preview. A release is published by the central workflow in [HL7EE/fhir.ee](https://github.com/HL7EE/fhir.ee) and consists of:

- the IG website at `https://fhir.ee/spd/<version>`
- the FHIR package `ee.fhir.spd#<version>` (`https://fhir.ee/spd/<version>/package.tgz`), listed in the fhir.ee package feed and picked up by the FHIR package registry ([packages2.fhir.org](https://packages2.fhir.org/packages/ee.fhir.spd)) and Simplifier.

The package is what validators, servers and other IGs use: they depend on `ee.fhir.spd` with a fixed version, the same way this IG depends on `ee.fhir.base`. A published package can never be changed or removed.

### When to release

Release a new version when implementers need it:

- SPD behaviour changes in production (new or changed API, search parameters, operations).
- Profiles, extensions, bindings or value sets change.
- An error in the published content is fixed (wrong code, cardinality, example).
- A dependency changes (e.g. a new `ee.fhir.base` version).

Do not release for:

- Work in progress or features not yet live in SPD. The CI preview shows them.
- Repository-only changes: build scripts, CI workflow, README.
- Small wording or typo fixes in narrative pages. Collect them into the next release.

Every published package stays in the registry forever and others may already depend on it, so fewer, meaningful releases are better than many small ones.

### Version and tag

The version has the form `X.Y.Z` ([semantic versioning](https://semver.org)):

- `X` (major): breaking changes
- `Y` (minor): new content that does not break existing use
- `Z` (patch): fixes only

One release = one version, written in three places that must be identical. Example for `1.0.0`:

| Where | Value |
|---|---|
| `sushi-config.yaml` → `version` | `1.0.0` |
| `publication-request.json` → `version` | `1.0.0` |
| `publication-request.json` → `path` | `https://fhir.ee/spd/1.0.0` |
| Git tag on `main` | `v1.0.0` |

The tag is the version with a `v` in front. The publication workflow builds exactly the commit the tag points to, and refuses to publish if the values do not match or the version is not higher than the latest published one.

A published version never changes: never move or reuse a published tag. To fix something, release a new version (a new package).

### Steps

1. Set the new `version` in `sushi-config.yaml`.
2. Set the same version in `publication-request.json` (`version`, `path`, `desc`). After the first release, remove `"first": true`.
3. Make sure all dependencies have fixed versions (no `current` or `dev`).
4. Build and check QA: aim for 0 errors, and explain any remaining error to the publisher team.
5. Merge to `main`.
6. Tag the merge commit and push the tag: `git tag v1.0.0 && git push origin v1.0.0`.
7. Ask the publisher team to publish `spd` at `v1.0.0`.
