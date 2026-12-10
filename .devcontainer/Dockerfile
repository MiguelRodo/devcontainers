FROM ghcr.io/miguelrodo/devcontainers-r-4.0.0:v1.0.0@sha256:7b4f6055345ffbd4691520c6e53e48912e6d70ef5be91ef6c800d5168de0ea45

USER root
LABEL io.miguelrodo.dcf.revision="3c142bd79654f6006caf5c88f8b2d840731d3c3c"

# Create the image user's standard R 4.0 library before warming the fixtures.
# A noninteractive renv activation does not reload R's library paths.
RUN su rstudio -c 'Rscript --vanilla -e '\''dir.create(path.expand(Sys.getenv("R_LIBS_USER")), recursive = TRUE, showWarnings = FALSE)'\'''
COPY features/dcf/test/_global/renv-cache-unified-build/fixture.R /tmp/unified-fixture.R
RUN Rscript --vanilla /tmp/unified-fixture.R \
    && mkdir -p /opt/unified-fixture/inputs \
    && mv /usr/local/share/renv-cache/lockfiles/unify-first \
          /usr/local/share/renv-cache/lockfiles/unify-second /opt/unified-fixture/inputs/ \
    && sha256sum /usr/local/share/renv-cache/lockfiles/apptainer-smoke/renv.lock \
          /opt/unified-fixture/inputs/unify-*/renv.lock > /opt/unified-fixture/input.sha256 \
    && rm /tmp/unified-fixture.R
COPY --chmod=0755 verify-hpc-image.sh /usr/local/bin/verify-hpc-image
