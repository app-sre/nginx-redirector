FROM registry.access.redhat.com/ubi9/nginx-120@sha256:f83d9c62c22e0d6f241fb38d42c460eb58611c2b812f06abaa5093c8e1aef6a2

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
