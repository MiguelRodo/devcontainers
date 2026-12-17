# projcli development image

For release `v1.1.0`, use `ghcr.io/miguelrodo/devcontainers-projcli@sha256:d1d2ac07c8ff60cd1e84f28d10b9557f091ff28940af41b6aae6e61f523b5af1` in `.devcontainer/devcontainer.json`. Publish from `projcli` with a new `projcli-vX.Y.Z` tag or manual dispatch.

Use **Pre-build Dev Container** with the intended `target_branch` and either an exact new version or a bump. The workflow reads previous versions from GHCR. Manual and tag builds share one publication queue.

A tag such as `v1.2.3` targets `main`. The tag `python-v1.2.3` targets the `python` branch and publishes `devcontainers-python:v1.2.3`. The tagged commit must be on the target branch. Use this only on branches with the v4 workflow. Keep experiments on manual dispatch and preserve historical tags.

Only a full release can advance `latest` or a shorter version tag. For reproducibility record the exact image digest, rebuild with that digest and check startup. To roll back, restore the previous digest and rebuild using compatible runtime storage.

## projcli development and diagnostic variant

The long-lived `projcli` branch defines this variant. It uses its own
`bioconductor/bioconductor_docker:RELEASE_3_23` base, non-root `rstudio` user,
common-utils/build-info and Rocker apt/Quarto features. It adds stable Rust via
checksum-verified rustup, C/C++ build tools, Python 3/venv, knitr/rmarkdown and
Poppler/qpdf. Quarto 1.10.19 matches projcli's existing renderer diagnostics;
its bundled Pandoc and TinyTeX supply HTML/PDF rendering without full TeX Live.
Rocker's r-packages Feature installs knitr and rmarkdown in the image.
No CMDStan, full OS upgrade or unrelated
repository/bootstrap tools are added. This is a large existing R base, not a
new claim of a minimal image. Only Linux x86-64 is exercised in CI.

The standard Rust feature requests ptrace and unconfined seccomp. The small
Dockerfile installs the official toolchain instead, without extra container
capabilities, security overrides, host mounts, Docker socket or credentials.
The context is `.devcontainer`; it contains no source/home/authentication COPY.
Codex is not installed or authenticated. Users handle that later themselves.

### Remote validation

The `projcli image smoke` PR workflow uses the same pinned `devcontainers/ci`
action as the publication action, with `push: never` and read-only permissions.
It runs `python3 tests/smoke.py` inside the resulting container as `rstudio`.
All Docker builds, Rust compilation and R/Quarto/PDF renders must stay on CI
while the operator's local machine is memory constrained.

The smoke reads sibling CSV input with Rust, Python and R in a path containing
spaces. It renders R Markdown and Quarto to embedded HTML and PDF with both
literal Markdown and knitr images. After relocating the output and hiding the
entire source tree, it verifies exact embedded PNG bytes in HTML, actual RGB
image pixels extracted from PDF, PDF structure and rendered CSV-derived text.
`smoke-evidence` retains named tool/package versions, commands and output files;
it never dumps environment values or process arguments. These are environment
checks, not projcli path-policy changes or proof of R/IDE/projr parity. No projr
source is installed or modified. See projcli diagnostic commit
`488adaf727668bdd6c3f46c544e3801ce92de24b` for the separate unmerged investigation.

### Publication and updates

Dependabot must run from default-branch configuration with a `target-branch:
projcli` entry for this variant. Its monthly update PRs target the long-lived
branch and run the same smoke checks; approved updates receive a new image
version through the existing prebuild action. Rust `stable` and TinyTeX resolve
at build time. Quarto's explicit version is an intentional compatibility pin;
review it alongside renderer diagnostics rather than assuming Dependabot
updates feature options. Version evidence plus the final image digest identify
the actual environment; rebuilding a source commit alone is not byte reproducibility.

After publication, obtain the registry digest from the remote build, verify the
published image with this smoke, and pin `image:tag@sha256:...` in projcli's
`.devcontainer/devcontainer.json`. A review-only candidate reference is not yet
a published image or a locally verified devcontainer. No local Docker startup,
Codex authentication, image visibility or repository setting changes are implied.

The smoke's `workflow_dispatch` is also registered on the default branch by
PR12. It checks out the reviewed long-lived `projcli` branch; supplying its
optional `image` input requires the exact package, SemVer tag and SHA256 digest.
It then consumes that prebuilt image without adding features or publishing.
Use this remote verification after normal publication and before finalizing the
consumer digest. Rendering smokes disable automatic TeX package installation,
so success must come from the image's installed toolchain.

Initial remote build/smoke passed at source head
`653add136713f01f35235e03bd588e98372058e9` in
[Actions run39558670289](https://github.com/MiguelRodo/devcontainers/actions/runs/39558670289).
Recorded versions included Rust/Cargo 1.99.1 stable, Python 3.12.3, R 4.6.1,
knitr 1.52, rmarkdown 2.32, Quarto 1.10.19, Pandoc 3.10 and TinyTeX v2026.10.
Later exact-head checks are required for subsequent changes. This was a
nonpublishing runner build; it supplies no registry digest or local editor claim.

## R storage in new builds

On Linux amd64 the r-packages 1.2.0 Feature supplies `renv3` and the matching
renvvv 0.17.0 R package. Run `renv3 doctor` to check them.

The Feature connects `.r-packages` in the checkout to
`/r-packages` as `rstudio` on creation. Build-time R installers run before
the storage Feature so they leave that path free. The hook does not restore
or snapshot projects.

## License

[MIT](LICENSE) © Miguel Julio Rodo
