# repos development image

For release `v1.1.0`, use `ghcr.io/miguelrodo/devcontainers-repos@sha256:1eede5f0cbff719869fdb1122dbc3b1c68eb2b1cf562d64e358f89c24f7ec914` in `.devcontainer/devcontainer.json`. Publish from `repos` with a new `repos-vX.Y.Z` tag or manual dispatch.

Use **Pre-build Dev Container** with the intended `target_branch` and either an exact new version or a bump. The workflow reads previous versions from GHCR. Manual and tag builds share one publication queue.

A tag such as `v1.2.3` targets `main`. The tag `python-v1.2.3` targets the `python` branch and publishes `devcontainers-python:v1.2.3`. The tagged commit must be on the target branch. Use this only on branches with the v4 workflow. Keep experiments on manual dispatch and preserve historical tags.

Only a full release can advance `latest` or a shorter version tag. For reproducibility record the exact image digest, rebuild with that digest and check startup. To roll back, restore the previous digest and rebuild using compatible runtime storage.

## License

[MIT](LICENSE) © Miguel Julio Rodo
