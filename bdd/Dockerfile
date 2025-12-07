FROM alpine:latest

# 1. Install dependencies required by OpenSearch
RUN apk update && apk add --no-cache \
    bash \
    curl \
    wget \
    tar \
    gzip \
    gcompat \
    openjdk17-jdk \
    ca-certificates \
    fontconfig

# 2. Create OpenSearch directory
RUN mkdir -p /usr/share/opensearch
WORKDIR /usr/share/opensearch

# Download & extract OpenSearch
ENV OPENSEARCH_VERSION=2.17.0
ENV OPENSEARCH_TARBALL="opensearch-${OPENSEARCH_VERSION}-linux-x64.tar.gz"

ENV OPENSEARCH_INITIAL_ADMIN_PASSWORD="admin"

RUN wget "https://artifacts.opensearch.org/releases/bundle/opensearch/${OPENSEARCH_VERSION}/${OPENSEARCH_TARBALL}" \
    && tar -xzf ${OPENSEARCH_TARBALL} --strip-components=1 \
    && rm ${OPENSEARCH_TARBALL} \
    ./opensearch-tar-install.sh

# Create persistent data directory
RUN mkdir -p /usr/share/opensearch/data && \
    adduser -D -u 1000 opensearch && \
    chown -R opensearch:opensearch /usr/share/opensearch

USER opensearch

# Environment configuration
ENV discovery.type=single-node
ENV plugins.security.disabled=true
ENV OPENSEARCH_JAVA_OPTS="-Xms512m -Xmx512m"

# Expose ports
EXPOSE 9200 9600 9300

RUN ip a

CMD ["./opensearch"]
