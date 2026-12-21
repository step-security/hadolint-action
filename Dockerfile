FROM ghcr.io/hadolint/hadolint:v2.17.0-alpine@sha256:4bddb3dfc0f5183dfd32ddd0d63b4371a472b1845dd967aef63bc2cd7a89a480

# hadolint ignore=DL3018
RUN apk add --no-cache --upgrade bash ca-certificates coreutils curl jq \
    libcrypto3=3.5.9-r0 libssl3=3.5.9-r0 musl=1.2.6-r3 musl-utils=1.2.6-r3 zlib=1.4-r0

COPY LICENSE README.md problem-matcher.json /
COPY hadolint.sh /usr/local/bin/hadolint.sh

ENTRYPOINT [ "/usr/local/bin/hadolint.sh" ]
