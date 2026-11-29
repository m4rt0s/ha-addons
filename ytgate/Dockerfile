# The upstream image is FROM scratch (no shell), so take its binary and run it
# from Alpine, where run.sh can read the app options.
ARG YTGATE_VERSION=1.0.1
FROM ghcr.io/m4rt0s/ytgate:${YTGATE_VERSION} AS ytgate

FROM alpine:3.22
RUN apk add --no-cache jq ca-certificates
COPY --from=ytgate /ytgate /usr/local/bin/ytgate
COPY run.sh /run.sh
RUN chmod +x /run.sh
ENTRYPOINT ["/run.sh"]
