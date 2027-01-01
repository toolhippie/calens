FROM ghcr.io/dockhippie/golang:1.27@sha256:3def70dff6ad6e77dd423e4652337e58bd778fa598db007aea73723a74d53c88 AS build

# renovate: datasource=github-tags depName=restic/calens
ENV CALENS_VERSION=v0.5.1

RUN git clone -b ${CALENS_VERSION} https://github.com/restic/calens.git /srv/app/src && \
  cd /srv/app/src && \
  GO111MODULE=on go install

FROM ghcr.io/dockhippie/alpine:3.25@sha256:98dfecf28e742ac74f5d41d517ec3d42dec592a76c2ab4a3a54c6a4567e42110
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/calens /usr/bin/
