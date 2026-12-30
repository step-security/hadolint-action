FROM ghcr.io/hadolint/hadolint:v2.19.0-alpine@sha256:6b34edd646702f76fa1d1ba443b158ddd34343d4c7dd155af854d07136cf0fef

# hadolint ignore=DL3018
RUN apk add --no-cache --upgrade bash ca-certificates coreutils curl jq \
    libcrypto3=3.5.9-r0 libssl3=3.5.9-r0 musl=1.2.6-r3 musl-utils=1.2.6-r3 zlib=1.4-r0

COPY LICENSE README.md problem-matcher.json /
COPY hadolint.sh /usr/local/bin/hadolint.sh

ENTRYPOINT [ "/usr/local/bin/hadolint.sh" ]
