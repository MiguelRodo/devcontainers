# devcontainers

Semantically versioned, pre-built [dev containers](https://containers.dev/) intended to be used as the base for other project devcontainers.

## Available containers

| Branch | Description | Image |
|--------|-------------|-------|
| `main` | Default R-focused container (BioConductor base, Quarto, renv) | `ghcr.io/miguelrodo/devcontainers:<tag>` |
| `<name>` | Branch name describes the container (e.g. `python`) | `ghcr.io/miguelrodo/devcontainers-<name>:<tag>` |

## How to use

Add a `.devcontainer/devcontainer.json` to your project referencing the desired image. For example:

```json
{
  "image": "ghcr.io/miguelrodo/devcontainers:v1.0.0",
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

This works with both VS Code and [Positron](https://github.com/posit-dev/positron).

## Adding or updating a container

Images are built and stored in this repository's GitHub Container Registry using the [`MiguelRodo/actions/prebuild-devcontainer`](https://github.com/MiguelRodo/actions) GitHub Action. A new image is built and published whenever a tag is pushed.

- **Default (`main`) container:** push a tag matching `v*` (e.g. `v1.0.1`). Always increment the version.
- **New container:** create a branch whose name reflects the container's purpose (e.g. `python`), then push a tag matching `<branch>-v*` (e.g. `python-v1.0.0`).

## R storage in new builds

On Linux amd64 the r-packages 1.1.0 Feature supplies `renv3` and the matching
renvvv 0.16.0 R package. Run `renv3 doctor` to check them.

The Feature connects `.r-packages` in the checkout to
`/r-packages` as `rstudio` on creation. Build-time R installers run before
the storage Feature so they leave that path free. The hook does not restore
or snapshot projects.

The image installs flowWorkspace from Bioconductor and pins both model
packages to the sources in [SATVILab's catalogue](https://github.com/SATVILab/SATVILab.r-universe.dev/blob/main/packages.json).
MIMOSA was removed in Bioconductor 3.18, so the build uses the archived
Bioconductor 1.38.0 package and RGLab's MIMOSA2 0.99.0.900. There is no
unified lockfile or cache purge.

## License

[MIT](LICENSE) © Miguel Julio Rodo