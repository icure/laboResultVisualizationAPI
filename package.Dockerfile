ARG version
FROM --platform=$BUILDPLATFORM europe-west1-docker.pkg.dev/taktik-icure/docker/ehealth-fhirviz-build:$version as builder

FROM docker.taktik.be/ubuntu-jdk:17.0.21.1
ARG version
ENV LANG=C.UTF-8
WORKDIR /app
COPY --from=builder /build/ehealth-fhirviz-$version.jar ./
COPY docker-entrypoint.sh /
VOLUME /tmp
RUN chmod +x /docker-entrypoint.sh
ENTRYPOINT ["/usr/bin/tini", "--", "/docker-entrypoint.sh"]
#HEALTHCHECK --interval=150s --timeout=5m --retries=1 --start-period=10m CMD curl -f -s --retry 10 --max-time 2 --retry-delay 15 --retry-all-errors http://localhost:8912/actuator/health/liveness || (kill -s 15 -1 && (sleep 10; kill -s 9 -1))
