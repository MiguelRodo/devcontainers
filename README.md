# devcontainers

[Read the devcontainers guide](https://miguelrodo.github.io/devcontainers/).

Semantically versioned, pre-built [dev containers](https://containers.dev/) intended to be used as the base for other project devcontainers.

## Available containers

| Branch | Description | Image |
|--------|-------------|-------|
| `main` | Production R 4.6.2, Bioconductor 3.24, arf 0.7.2, Quarto and r-packages 1.1.0 in source | `ghcr.io/miguelrodo/devcontainers-main:<tag>` |
| `go-dev`, `projcli`, `projects`, `repos` | Other ordinary containers, named for their purpose | `ghcr.io/miguelrodo/devcontainers-<branch>:<tag>` |
| `testing-*` | Experimental configurations and dependency development. Not for production use | `ghcr.io/miguelrodo/devcontainers-testing-<name>:<tag>` |

The `2026-mimosa-stan` image is pinned for research. The `r-4.0.0`, `r-latest` and `hpc-unified-*` branches are frozen test branches kept for their published images and existing references. Their work continues on `testing-r-4.0.0-apptainer`, `testing-r-latest-apptainer` and `testing-hpc-unified-*`.

## How to use

Add a `.devcontainer/devcontainer.json` to your project referencing the desired image. For example:

```json
{
  "image": "ghcr.io/miguelrodo/devcontainers-main:v1.19.0",
  "customizations": {
    "vscode": {
      "extensions": [
        "quarto.quarto",
        "mathematic.vscode-pdf"
      ]
    }
  }
}
```

This works with both VS Code and [Positron](https://github.com/posit-dev/positron). In VS Code the R extension uses arf with bracketed paste. On creation, the Dev Container runs `setupmjr r` to configure arf and lintr. Existing settings are preserved. See the [R console guide](https://miguelrodo.github.io/devcontainers/#r-console).

The pinned `v1.19.0` image includes the renv-cache tools and a small pinned restore fixture. Project dependencies require their own lockfile. Run `renv-cache-restore --restore` explicitly from the project. Keep its activation files and a separate writable `/renv/runtime` for each incompatible image. Leave `/renv/cache` visible.

## Building the current branch

The [development configuration](.devcontainer/devcontainer.json) uses
`ghcr.io/miguelrodo/devcontainerfeatures/r-packages:1.1.0` as its only R
storage Feature. Rebuild from source to use it. Published tags keep their
original storage layout. Avoid layering another storage Feature onto either image.

On Linux amd64 the Feature installs the `renv3` CLI and matching renvvv
0.16.0 R package. Run `renv3 doctor` to check them. The Feature prewarms
only exact versions for the pinned public smoke fixture. At creation the Feature connects private workspace storage in
`.r-packages` to `/r-packages`, leaving `/renv/cache` visible. Opening a
workspace leaves project dependencies unchanged. In an activated project
with a reviewed lock, run `Rscript -e 'renv::restore(prompt = FALSE)'` and
check `renv::status()`. Warm your project's own dependencies before going offline.

## Verify this image

Use `ghcr.io/miguelrodo/devcontainers-main@sha256:615ab3d212b00977847d3703068eb3187f97416113fc6a3a4f35df0420e939ff` to reproduce `v1.19.0` from the [published build](https://github.com/MiguelRodo/devcontainers/actions/runs/49088214062). Review the [startup checks](https://github.com/MiguelRodo/devcontainers/actions/runs/49088558312) before updating a project.

## Adding or updating a container

Use **Pre-build Dev Container** with the intended `target_branch` and either an exact new version or a bump. The workflow reads previous versions from GHCR. Manual and tag builds share one publication queue.

A tag such as `v1.2.3` targets `main`. The tag `python-v1.2.3` targets the `python` branch and publishes `devcontainers-python:v1.2.3`. The tagged commit must be on the target branch. Use this only on branches with the v4 workflow. Keep experiments on manual dispatch and preserve historical tags.

Only a full release can advance `latest` or a shorter version tag. For reproducibility record the exact image digest, rebuild with that digest and check startup. To roll back, restore the previous digest and rebuild using compatible runtime storage.

## License

[MIT](LICENSE) © Miguel Julio Rodo
