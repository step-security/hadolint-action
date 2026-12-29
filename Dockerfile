FROM ghcr.io/hadolint/hadolint:v2.18.0-alpine@sha256:5c874aeac6e98d5b796a2b77e79252f78cad4fbc4ade7a2a1cb4244f2291e6eb

# hadolint ignore=DL3018
RUN apk add --no-cache --upgrade bash ca-certificates coreutils curl jq \
    libcrypto3=3.5.9-r0 libssl3=3.5.9-r0 musl=1.2.6-r3 musl-utils=1.2.6-r3 zlib=1.4-r0

COPY LICENSE README.md problem-matcher.json /
COPY hadolint.sh /usr/local/bin/hadolint.sh

ENTRYPOINT [ "/usr/local/bin/hadolint.sh" ]
