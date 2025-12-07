FROM alpine:latest

# 1. Install dependencies required by OpenSearch
RUN apk update && apk add --no-cache \
    bash \
    curl \
    wget \
    tar \
    gzip \
    gcompat \
    openjdk17 \
    ca-certificates \
    fontconfig \
    libc6-compat

# 2. Create OpenSearch directory
RUN mkdir -p /usr/share/opensearch
WORKDIR /usr/share/opensearch

# Download & extract OpenSearch
ENV OPENSEARCH_VERSION=2.17.0
ENV OPENSEARCH_TARBALL="opensearch-${OPENSEARCH_VERSION}-linux-x64.tar.gz"

ENV OPENSEARCH_INITIAL_ADMIN_PASSWORD="admin"

RUN wget "https://artifacts.opensearch.org/releases/bundle/opensearch/${OPENSEARCH_VERSION}/${OPENSEARCH_TARBALL}" \
    && tar -xzf ${OPENSEARCH_TARBALL} --strip-components=1 \
    && rm ${OPENSEARCH_TARBALL}

# Remove the bundled JDK (it’s incompatible with Alpine)
RUN rm -rf /usr/share/opensearch/jdk

# Create persistent data directory and user
RUN mkdir -p /usr/share/opensearch/data && \
    adduser -D -u 1000 opensearch && \
    chown -R opensearch:opensearch /usr/share/opensearch && \
    ip a

USER opensearch

# Environment configuration
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk
ENV PATH=$JAVA_HOME/bin:$PATH
ENV discovery.type=single-node
ENV plugins.security.disabled=true
ENV OPENSEARCH_JAVA_OPTS="-Xms512m -Xmx512m"

# Expose ports
EXPOSE 9200 9600 9300

CMD ["./bin/opensearch", "-Eplugins.security.disabled=true", "-Enetwork.host=0.0.0.0"]