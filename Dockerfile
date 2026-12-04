# CLI versions are fixed per campaign; credentials never enter this build.
FROM node:24-bookworm-slim@sha256:f3690d9da7fcdea20facb2f14f08cbd0f6e442164d8b4bae44f11e850597b48f AS node
FROM ruby:3.4-bookworm@sha256:9d047dfbfd4d94305e66bcb5317d58af0ac6b8b77f892d497c728e45c0e0afba
COPY --from=node /usr/local/ /usr/local/
ARG PI_VERSION=1.8.0
ARG SUBAGENTS_VERSION=0.81.0
ARG CODEX_VERSION=0.173.0
ARG CLAUDE_VERSION=2.1.335
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git make gcc g++ rustc cargo golang-go default-jdk-headless \
    perl python3 python3-venv lua5.4 guile-3.0 ocaml ghc \
    && rm -rf /var/lib/apt/lists/*
RUN python3 -m venv /opt/python && /opt/python/bin/pip install --no-cache-dir mypy==1.19.0 \
    && gem install steep -v 1.10.0 --no-document \
    && npm install -g "@earendil-works/pi-coding-agent@${PI_VERSION}" \
      "@openai/codex@${CODEX_VERSION}" "@anthropic-ai/claude-code@${CLAUDE_VERSION}" tsx@4.21.0 typescript@5.9.3 \
    && mkdir /opt/pi && cd /opt/pi && npm init -y \
    && npm install --save-exact "pi-subagents@${SUBAGENTS_VERSION}" \
      "@earendil-works/pi-coding-agent@${PI_VERSION}"
ENV PATH="/opt/python/bin:${PATH}" \
    HOME=/home/bench PI_OFFLINE=1 DISABLE_AUTOUPDATER=1 \
    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
RUN useradd --uid 1000 --create-home bench \
    && mkdir -p /run/bench /opt/benchmark/docker \
    && chown bench:bench /run/bench
COPY SPEC-v1.txt SPEC-v2.txt test-v1.sh test-v2.sh /opt/benchmark/
COPY docker/ /opt/benchmark/docker/
USER bench
WORKDIR /run/bench
CMD ["sleep", "infinity"]
