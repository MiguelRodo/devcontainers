# projects development image

For release `v1.1.0`, use `ghcr.io/miguelrodo/devcontainers-projects@sha256:114b054202dedb71dccad06bbd4337aae1cdf372010c4b4f47b79e9a0f8af34a` in `.devcontainer/devcontainer.json`. Publish from `projects` with a new `projects-vX.Y.Z` tag or manual dispatch.

Use **Pre-build Dev Container** with the intended `target_branch` and either an exact new version or a bump. The workflow reads previous versions from GHCR. Manual and tag builds share one publication queue.

A tag such as `v1.2.3` targets `main`. The tag `python-v1.2.3` targets the `python` branch and publishes `devcontainers-python:v1.2.3`. The tagged commit must be on the target branch. Use this only on branches with the v4 workflow. Keep experiments on manual dispatch and preserve historical tags.

Only a full release can advance `latest` or a shorter version tag. For reproducibility record the exact image digest, rebuild with that digest and check startup. To roll back, restore the previous digest and rebuild using compatible runtime storage.

## License

[MIT](LICENSE) © Miguel Julio Rodo
