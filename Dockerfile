FROM registry.access.redhat.com/ubi9/nginx-120@sha256:338467c276f0d28e0d80a18379458e336423087816ea90507525ee6972567a5b

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
