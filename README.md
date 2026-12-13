# R 4.4.3

A dev container for running analyses on R 4.4.3, for example to reproduce a study with the R version it was written for.

It uses [`rocker/geospatial:4.4.3`](https://rocker-project.org/images/versioned/rstudio.html), which includes the tidyverse, pandoc, TinyTeX and the spatial system libraries (GDAL, GEOS, PROJ). Its default CRAN repository is a snapshot from the end of R 4.4.3's release period, so packages install at versions contemporary with R 4.4.3.

```json
{ "image": "ghcr.io/miguelrodo/devcontainers-r-4.4.3:<tag>" }
```

For a project with an `renv.lock`, restore it with `renv-cache-restore --restore`.

Publish by running the "Pre-build Dev Container" workflow with `target_branch` set to `r-4.4.3`.

## License

[MIT](LICENSE) © Miguel Julio Rodo
