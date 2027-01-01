# hadolint ignore=DL3007
FROM thinca/vim:latest@sha256:4aa863fa679e85392884184abeeb1c403a366f34d6db1a5543a265df0104ca29

# reviewdog
ENV REVIEWDOG_VERSION=v0.21.3

# hadolint ignore=DL4006
RUN wget -O - -q https://raw.githubusercontent.com/reviewdog/reviewdog/master/install.sh| sh -s -- -b /usr/local/bin/ ${REVIEWDOG_VERSION}
# hadolint ignore=DL3018
RUN apk add --no-cache git && \
    rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
