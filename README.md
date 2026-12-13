# devcontainers

[Read the devcontainers guide](https://miguelrodo.github.io/devcontainers/).

Semantically versioned, pre-built [dev containers](https://containers.dev/) intended to be used as the base for other project devcontainers.

## Available containers

| Branch | Description | Image |
|--------|-------------|-------|
| `main` | Production R 4.6.2, Bioconductor 3.24, arf 0.7.2, Quarto and renv-cache 1.18.1 | `ghcr.io/miguelrodo/devcontainers-main:<tag>` |
| `2026-mimosa-stan`, `go-dev`, `projcli`, `projects`, `repos` | Other ordinary containers, named for their purpose | `ghcr.io/miguelrodo/devcontainers-<branch>:<tag>` |
| `testing-*` | Experimental configurations and dependency development. Not for production use | `ghcr.io/miguelrodo/devcontainers-testing-<name>:<tag>` |

The `r-4.0.0`, `r-latest` and `hpc-unified-*` branches are frozen test branches kept for their published images and existing references. Their work continues on `testing-r-4.0.0-apptainer`, `testing-r-latest-apptainer` and `testing-hpc-unified-*`.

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

Use `main` for current R and Bioconductor. The production image includes the renv-cache tools and a small pinned restore fixture. Project dependencies require their own lockfile. Run `renv-cache-restore --restore` explicitly from the project. Keep its activation files and a separate writable `/renv/runtime` for each incompatible image. Leave `/renv/cache` visible.

## Adding or updating a container

Images are built and stored in this repository's GitHub Container Registry using the [`MiguelRodo/actions/prebuild-devcontainer`](https://github.com/MiguelRodo/actions) GitHub Action. A new image is built and published when a tag is pushed or the workflow is run manually.

- **Default (`main`) container:** push a tag matching `v*` (e.g. `v1.0.1`). Always increment the version.
- **Other containers:** create a branch whose name reflects the container's purpose (e.g. `python`). Publish it by running the workflow manually with `target_branch` set to that branch. The image is named after `target_branch`. A tag push has no target branch and publishes to the `main` image name.
- **Experiments:** use a `testing-<name>` branch and publish it only through a manual run with `target_branch` set to that branch. See [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE) © Miguel Julio Rodo