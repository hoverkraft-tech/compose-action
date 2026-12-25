FROM ghcr.io/hoverkraft-tech/docker-base-images/super-linter:2.1.1@sha256:54d5047d577227d41238f83e1c7b8b140c957de6fe7031da62de299bb466f5e2
HEALTHCHECK --interval=5m --timeout=10s --start-period=30s --retries=3 CMD ["/bin/sh","-c","test -d /github/home"]
ARG UID=1000
ARG GID=1000
USER ${UID}:${GID}
