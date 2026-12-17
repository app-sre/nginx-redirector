FROM registry.access.redhat.com/ubi9/nginx-120@sha256:a382b7c01144fe39f3f244a974dd52918355ee44117e465c1b6433f6e1cce359

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
