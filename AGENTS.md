# Maintaining this repository

This repository publishes simple, reusable dev container images. It also hosts experiments, but only on dedicated testing branches. Keep these purposes separate.

## Branches

- `main` is the stable, general-purpose production R image. Never use it as an experimental or testing branch.
- Other ordinary container branches (`2026-mimosa-stan`, `go-dev`, `projcli`, `projects`, `repos`) follow the same simplicity and stability rules.
- Experimental integration and dependency development (renvvv, DevContainerFeatures, provisioning, new tooling) happens only on branches named `testing-<topic>`.
- `r-4.0.0`, `r-latest` and `hpc-unified-*-3c142bd` are frozen legacy test refs kept for published images and existing worktrees. Continue their work on the matching `testing-*` branch. Do not publish from them.
- Check the branch and image tag first. A change on a branch does not alter an already published image. Never force-push, rewrite published history or delete published images.

## Ordinary container branches

- Prefer a single `.devcontainer/devcontainer.json` that references an upstream image and released Features. Prefer declarative configuration over custom implementations.
- Justify every additional file by an actual container requirement. Keep a Dockerfile only when the image genuinely needs it. On `main` it pins the Bioconductor base, checks the R version and bakes the small restore fixture.
- Do not add vendored or local Features, submodules, unreleased dependency snapshots, private package API calls or experimental provisioning scripts.
- Testing the production image's own functionality is encouraged. Developing or testing future versions of its dependencies is not. Consume successful experiments through released dependencies, not by merging their implementation.
- Keep straightforward smoke tests in `.github/workflows/devcontainer-build.yml`: check versions, arf and lintr settings, load a dependency and run a disconnected restore as the development user. Distinguish the small smoke fixture from a complete project benchmark.

## Testing branches

- Testing branches may add whatever is reasonably needed: Dockerfiles, development dependency versions, local Features, fixtures, scripts and specialised workflows.
- They must never publish under ordinary image names or tags. Publish only through a manual workflow run with `target_branch` set to the testing branch, giving `devcontainers-testing-<topic>`. Do not push release tags from a testing branch, because tag builds publish to the `main` image name. Do not mirror testing images into ordinary packages.

## R and Bioconductor images

- Start Bioconductor environments from the matching official image. Verify the R patch, Bioconductor release, architecture and provider indexes after activation. Leave institutional repositories opt-in and use the upstream layers and available binaries first.
- Keep one project configuration and one owner of R storage. Check the Feature version already baked into the image before documenting a command. Preserve the image cache, separate writable state for incompatible builds and keep lockfile updates explicit.

## Documentation and release

- Keep the README and `docs/index.qmd` aligned with published tags and digests. Run `quarto render docs` after website edits. Use the release workflow for publication.

## Coding and review

For coding and code review, read `.agents/skills/ponytail/SKILL.md` and use full mode by default. Use ultra only when explicitly requested. Repository-specific requirements for correctness, reproducibility, security and validation take precedence.

## Engineering principles

Optimise for operational simplicity, reliability, reproducibility and
recoverability. Assume capable coding agents will maintain the
implementation. Additional implementation complexity is acceptable when
it demonstrably improves these properties or reduces human intervention.
Prefer the simplest design that achieves those outcomes. Avoid unnecessary
coupling, dependencies and failure modes. Preserve deliberate safeguards
unless they are redundant, obsolete or better addressed by a simpler design.

Keep scientific assumptions, statistical methods, data transformations
and analytical decisions transparent, independently testable and
understandable to human researchers.
