# blood-stars container image: CLI + HTTP chart endpoint in one binary.
#
#   docker build -t blood-stars .
#   docker run --rm -p 8787:8787 -e GITHUB_TOKEN=... blood-stars
#   open 'http://127.0.0.1:8787/v1/chart?repo=owner/name'

FROM ubuntu:24.04 AS build

ARG BLOOD_VERSION=0.0.29
ENV PATH=/root/.blood/bin:$PATH

RUN apt-get update \
    && apt-get install -y --no-install-recommends clang lld curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL --retry 4 -o /tmp/blood-install.sh "https://raw.githubusercontent.com/anomalyco/blood/v${BLOOD_VERSION}/tools/install/install.sh" \
    && sh /tmp/blood-install.sh --version "${BLOOD_VERSION}"

WORKDIR /src
COPY . .
RUN blood check \
    && blood lint src/ \
    && blood test --engine vm --all-reaching \
    && blood build bloodstars.main -o /out/blood-stars

FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY --from=build /out/blood-stars /usr/local/bin/blood-stars

ENV BLOOD_STARS_CACHE=/var/cache/blood-stars
VOLUME /var/cache/blood-stars
EXPOSE 8787

ENTRYPOINT ["blood-stars"]
CMD ["--serve", "--host", "0.0.0.0", "--port", "8787", "--cache-dir", "/var/cache/blood-stars"]
