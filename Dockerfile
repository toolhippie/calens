FROM ghcr.io/dockhippie/golang:1.27@sha256:54b50c0abdfd4c48d19d2bfed8a3552108a5c5f03104e34da89b6a7faffa9fb5 AS build

# renovate: datasource=github-tags depName=restic/calens
ENV CALENS_VERSION=v0.4.0

RUN git clone -b ${CALENS_VERSION} https://github.com/restic/calens.git /srv/app/src && \
  cd /srv/app/src && \
  GO111MODULE=on go install

FROM ghcr.io/dockhippie/alpine:3.23@sha256:e9d0c7f6eb2f0334307338c6c8f844953c83cdf096173a101ab3567850b25dc9
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/calens /usr/bin/
