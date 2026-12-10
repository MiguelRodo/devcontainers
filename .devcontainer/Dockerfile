FROM rocker/r-ver:4.0.0@sha256:b535e8fa40eb474914d9c7fd73263b28a5c8c239ca88b53982b839055c087be8

RUN useradd --create-home --shell /bin/bash rstudio

RUN Rscript --vanilla -e 'stopifnot(getRversion() == "4.0.0")'
COPY renv-fixture/renv.lock /usr/local/share/renv-cache/lockfiles/apptainer-smoke/renv.lock
