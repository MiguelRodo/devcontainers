#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 3 || $(id -u) == 0 ]]; then
    echo "Usage as a non-root user: verify-hpc-image R_VERSION RENV_PIN SCRATCH_PACKAGE" >&2
    exit 2
fi
r_version=$1
renv_pin=$2
scratch_package=$3
fixture=/usr/local/share/renv-cache/lockfiles/apptainer-smoke/renv.lock
snapshots=/usr/local/share/renv-cache/lockfiles/_unified

test ! -e /opt/unified-fixture/repo/src/contrib/PACKAGES
sha256sum -c /opt/unified-fixture/input.sha256

work=$(mktemp -d)
trap 'cd /; rm -rf -- "$work"' EXIT
mkdir "$work/home"
export HOME="$work/home"
export RENV_CONFIG_SANDBOX_ENABLED=FALSE
export RENV_PATHS_CACHE=/renv/cache

Rscript --vanilla -e '
    args <- commandArgs(TRUE)
    source("/usr/local/share/renv-cache/pak.R")
    paths <- renv_cache_tool_paths()
    tool <- loadNamespace("renvvv")
    cache <- grep("^/renv/cache/", renv::paths$cache(), value = TRUE)
    entries <- function(package, version) {
        Sys.glob(file.path(cache, package, version, "*", package, "DESCRIPTION"))
    }
    stopifnot(getRversion() == args[1L], getNamespaceVersion(tool) == "0.9.0",
              normalizePath(getNamespaceInfo(tool, "path")) == paths[["renvvv"]],
              identical(unname(renv_cache_renvvv[["url"]]),
                        "https://github.com/MiguelRodo/renvvv/releases/download/v0.9.0/renvvv_0.9.0.tar.gz"),
              length(cache) > 0L, !length(entries(args[2L], "*")),
              length(entries("dcUnifiedOrphan", "1.0.0")) > 0L)
    for (pkg in c("dcUnifiedFirst", "dcUnifiedLast", "dcUnifiedExtra")) {
        for (version in c("1.0.0", "2.0.0")) {
            stopifnot(length(entries(pkg, version)) > 0L)
        }
    }
    message("Loaded R ", getRversion(), " with the published renvvv 0.9.0 provider.")
' "$r_version" "$scratch_package"

new_project() {
    mkdir "$work/$1"
    cd "$work/$1"
    export R_LIBS_USER="$PWD/r-library"
    export RENV_PATHS_ROOT="$PWD/state"
    export RENV_PATHS_LIBRARY_ROOT="$PWD/library"
    export RENV_PATHS_SANDBOX="$PWD/sandbox"
    export RENV_PATHS_CACHE="$PWD/cache:/renv/cache"
    mkdir "$R_LIBS_USER" "$PWD/cache"
}

new_project legacy
cp "$fixture" renv.lock
renv-cache-restore --restore
Rscript -e '
    args <- commandArgs(TRUE)
    lock <- renv::lockfile_read("renv.lock")
    stopifnot(getRversion() == args[1L], getNamespaceVersion("renv") == args[2L],
              lock$Packages$renv$Version == args[2L], packageVersion("digest") == "0.6.37",
              startsWith(normalizePath(find.package("digest")), "/renv/cache/"),
              nchar(digest::digest("Apptainer baked cache")) == 32L, "digest" %in% names(getLoadedDLLs()))
' "$r_version" "$renv_pin"
cmp "$fixture" renv.lock

for mode in restore update; do
    new_project "$mode"
    if [[ "$mode" == update ]]; then
        renv-cache-copy-lockfile --update
        version=2.0.0
    else
        renv-cache-copy-lockfile
        version=1.0.0
    fi
    cmp "renv.lock" "$snapshots/$mode/renv.lock"
    renv-cache-restore --restore
    Rscript -e '
        version <- commandArgs(TRUE)[1L]
        records <- renv::lockfile_read("renv.lock")$Packages
        packages <- c("dcUnifiedFirst", "dcUnifiedLast", "dcUnifiedExtra")
        stopifnot(setequal(names(records), packages))
        library <- .libPaths()[1L]
        for (package in packages) {
            path <- file.path(library, package)
            ns <- loadNamespace(package, lib.loc = library)
            stopifnot(records[[package]]$Version == version,
                      nzchar(Sys.readlink(path)),
                      startsWith(normalizePath(path, mustWork = TRUE), "/renv/cache/"),
                      as.character(getNamespaceVersion(ns)) == version,
                      getExportedValue(ns, "fixture_version")() == version)
        }
    ' "$version"
    cmp "renv.lock" "$snapshots/$mode/renv.lock"
done

sha256sum -c /opt/unified-fixture/input.sha256
echo "Offline legacy pin, both unified snapshots, and baked cache verified."
