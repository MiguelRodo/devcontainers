# devcontainers

[Read the devcontainers guide](https://miguelrodo.github.io/devcontainers/).

Semantically versioned, pre-built [dev containers](https://containers.dev/) intended to be used as the base for other project devcontainers.

## Available containers

| Branch | Description | Image |
|--------|-------------|-------|
| `main` | Production R 4.6.2, Bioconductor 3.24, arf 0.7.2, Quarto and renv-cache 1.18.1 | `ghcr.io/miguelrodo/devcontainers-main:<tag>` |
| `<name>` | Branch name describes the container (e.g. `python`) | `ghcr.io/miguelrodo/devcontainers-<name>:<tag>` |

## How to use

Add a `.devcontainer/devcontainer.json` to your project referencing the desired image. For example:

```json
{
  "image": "ghcr.io/miguelrodo/devcontainers-main:v1.18.0",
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

Use `main` for current R and Bioconductor. The `r-4.0.0` and `r-latest` branches are compatibility test images. The production image includes the renv-cache tools and a small pinned restore fixture. Project dependencies require their own lockfile. Run `renv-cache-restore --restore` explicitly from the project. Keep its activation files and a separate writable `/renv/runtime` for each incompatible image. Leave `/renv/cache` visible.

[Configure optional R repositories and approved release binaries](binaries.md).

## Adding or updating a container

Images are built and stored in this repository's GitHub Container Registry using the [`MiguelRodo/actions/prebuild-devcontainer`](https://github.com/MiguelRodo/actions) GitHub Action. A new image is built and published whenever a tag is pushed.

- **Default (`main`) container:** push a tag matching `v*` (e.g. `v1.0.1`). Always increment the version.
- **New container:** create a branch whose name reflects the container's purpose (e.g. `python`), then push a tag matching `<branch>-v*` (e.g. `python-v1.0.0`).

## License

[MIT](LICENSE) © Miguel Julio Rodo