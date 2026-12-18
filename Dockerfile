FROM registry.access.redhat.com/ubi9/nginx-120@sha256:50e27e20d39a8d8349066d56650b3affc69bd68cfa3725aa4d36d2db254a06c6

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
