# hadolint ignore=DL3007
FROM thinca/vim:latest@sha256:25b62309ed11bfe6472deddf870377f7e1fab8ca6983c37404db53a3a00a1923

# reviewdog
ENV REVIEWDOG_VERSION=v0.21.3

# hadolint ignore=DL4006
RUN wget -O - -q https://raw.githubusercontent.com/reviewdog/reviewdog/master/install.sh| sh -s -- -b /usr/local/bin/ ${REVIEWDOG_VERSION}
# hadolint ignore=DL3018
RUN apk add --no-cache git && \
    rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
