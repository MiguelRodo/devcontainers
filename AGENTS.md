# Maintaining the general R image

- Check the branch and image tag first. Production inputs live in `.devcontainer/`. Keep compatibility branches and published digests identifiable in docs. A change on main does not alter a released image.
- Start Bioconductor environments from the matching official image. Verify the R patch, Bioconductor release, architecture and provider indexes after activation. Leave institutional repositories opt-in and use the upstream layers and available binaries first.
- Keep one project configuration and one owner of R storage. Check the Feature version already baked into the image before documenting a command. Preserve the image cache, separate writable state for incompatible builds and keep lockfile updates explicit.
- For image changes use the candidate checks in `.github/workflows/devcontainer-build.yml`, including a disconnected restore as the development user. Check versions and load a dependency. Distinguish the small smoke fixture from a complete project benchmark.
- Keep the README and `docs/index.qmd` aligned with published tags. Run `quarto render docs` after website edits. Use the release workflow for publication.

## Coding and review

For coding and code review, read `.agents/skills/ponytail/SKILL.md` and use full mode by default. Use ultra only when explicitly requested. Repository-specific requirements for correctness, reproducibility, security and validation take precedence.
