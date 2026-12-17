FROM bioconductor/bioconductor_docker:RELEASE_3_24@sha256:4d674c1916aecfe940d95a8135fa67f2529aa431364fb3b7ff2d23a52a8ed363

LABEL io.github.miguelrodo.r-packages="1"
COPY renv-fixture/renv.lock /usr/local/share/restore-smoke/renv.lock
RUN --mount=type=bind,source=bootstrap.R,target=/bootstrap.R --mount=type=tmpfs,target=/tmp \
    Rscript --vanilla /bootstrap.R && chmod -R a+rX /renv/cache
