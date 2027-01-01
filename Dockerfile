FROM ghcr.io/hadolint/hadolint:v2.20.0-alpine@sha256:dd1bdb0186e7a2afea2a32f3fbb06b7ae401bd498e7f115fd5c820ab0e6bb519

# hadolint ignore=DL3018
RUN apk add --no-cache --upgrade bash ca-certificates coreutils curl jq \
    libcrypto3=3.5.9-r0 libssl3=3.5.9-r0 musl=1.2.6-r3 musl-utils=1.2.6-r3 zlib=1.4-r0

COPY LICENSE README.md problem-matcher.json /
COPY hadolint.sh /usr/local/bin/hadolint.sh

ENTRYPOINT [ "/usr/local/bin/hadolint.sh" ]
