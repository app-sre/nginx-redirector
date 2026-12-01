FROM registry.access.redhat.com/ubi9/nginx-120@sha256:79b92d55b3a84f94873c52ec19ed2aea14aeda0920143318892181f09a993fb2

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
