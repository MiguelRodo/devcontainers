FROM ghcr.io/miguelrodo/devcontainers-r-latest@sha256:040fde05aae30240904fc4e0c4e5b9b055f394a2876a1a03485fdf71461699a1

USER root
LABEL io.miguelrodo.dcf.revision="3c142bd79654f6006caf5c88f8b2d840731d3c3c" \
      org.opencontainers.image.source="https://github.com/MiguelRodo/devcontainers"

COPY features/dcf/test/_global/renv-cache-unified-build/fixture.R /tmp/unified-fixture.R
RUN Rscript --vanilla /tmp/unified-fixture.R \
    && mkdir -p /opt/unified-fixture/inputs \
    && mv /usr/local/share/renv-cache/lockfiles/unify-first \
          /usr/local/share/renv-cache/lockfiles/unify-second /opt/unified-fixture/inputs/ \
    && sha256sum /usr/local/share/renv-cache/lockfiles/apptainer-smoke/renv.lock \
          /opt/unified-fixture/inputs/unify-*/renv.lock > /opt/unified-fixture/input.sha256 \
    && rm /tmp/unified-fixture.R
COPY --chmod=0755 verify-hpc-image.sh /usr/local/bin/verify-hpc-image
