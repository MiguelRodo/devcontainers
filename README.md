# R 4.1.1

A dev container for running analyses on R 4.1.1, for example to reproduce a study with the R version it was written for.

It uses [`rocker/geospatial:4.1.1`](https://rocker-project.org/images/versioned/rstudio.html), which includes the tidyverse, pandoc, TinyTeX and the spatial system libraries (GDAL, GEOS, PROJ). Its default CRAN repository is a snapshot from the end of R 4.1.1's release period, so packages install at versions contemporary with R 4.1.1.

```json
{ "image": "ghcr.io/miguelrodo/devcontainers-r-4.1.1:<tag>" }
```

For a project with an `renv.lock`, restore it with `renv-cache-restore --restore`.

Publish by running the "Pre-build Dev Container" workflow with `target_branch` set to `r-4.1.1`.

## License

[MIT](LICENSE) © Miguel Julio Rodo
