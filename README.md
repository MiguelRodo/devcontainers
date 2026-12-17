# go-dev development image

For release `v0.2.0`, use `ghcr.io/miguelrodo/devcontainers-go-dev@sha256:40bbcffc686de1ae2aaab5656d09bf0de10fe7ec9ea7a1aae46d7e3e24621b5b` in `.devcontainer/devcontainer.json`. Publish from `go-dev` with a new `go-dev-vX.Y.Z` tag or manual dispatch.

Use **Pre-build Dev Container** with the intended `target_branch` and either an exact new version or a bump. The workflow reads previous versions from GHCR. Manual and tag builds share one publication queue.

A tag such as `v1.2.3` targets `main`. The tag `python-v1.2.3` targets the `python` branch and publishes `devcontainers-python:v1.2.3`. The tagged commit must be on the target branch. Use this only on branches with the v4 workflow. Keep experiments on manual dispatch and preserve historical tags.

Only a full release can advance `latest` or a shorter version tag. For reproducibility record the exact image digest, rebuild with that digest and check startup. To roll back, restore the previous digest and rebuild using compatible runtime storage.

## R storage in new builds

On Linux amd64 the r-packages 1.1.0 Feature supplies `renv3` and the matching
renvvv 0.16.0 R package. Run `renv3 doctor` to check them.

The Feature connects `.r-packages` in the checkout to
`/r-packages` as `rstudio` on creation. Build-time R installers run before
the storage Feature so they leave that path free. The hook does not restore
or snapshot projects. The existing post-create step then uses pak to install
dependencies when the checkout contains a DESCRIPTION file.

## License

[MIT](LICENSE) © Miguel Julio Rodo
