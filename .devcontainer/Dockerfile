FROM bioconductor/bioconductor_docker:RELEASE_3_23
LABEL io.github.miguelrodo.r-packages="1"

COPY cli-versions.pref /etc/apt/preferences.d/cli-versions.pref

# Bioconductor removed MIMOSA in 3.18. Use the archived release source.
RUN Rscript - <<'RS'
site <- .Library.site[dir.exists(.Library.site) & file.access(.Library.site, 2L) == 0L][1L]
stopifnot(!is.na(site))
Sys.setenv(R_USER_CACHE_DIR = tempdir())
if (!requireNamespace("pak", quietly = TRUE)) {
  install.packages("pak", lib = site, repos = "https://cloud.r-project.org")
}
pak::pkg_install(c(
  # cytolib 2.24 bundles Boost.Filesystem sources incompatible with BH 1.93.
  "BH@1.90.0-1",
  "flowWorkspace",
  "bioc/MIMOSA@477a1a320fcccbf7264aeb491d828de79b490c23",
  "RGLab/MIMOSA2@7d341920f84e86ba2b822aff1b2d101fe354c5ac"
), lib = site, ask = FALSE)
stopifnot(packageVersion("BH", lib.loc = site) == "1.90.0-1",
          packageVersion("MIMOSA", lib.loc = site) == "1.38.0",
          packageVersion("MIMOSA2", lib.loc = site) == "0.99.0.900")
RS
