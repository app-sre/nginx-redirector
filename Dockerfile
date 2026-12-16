FROM registry.access.redhat.com/ubi9/nginx-120@sha256:c9c1c8dec33e0174f7d31c1b3ac8b14d837e25fa9085a62ec2cd2d176b7944f7

COPY nginx.conf.template /
COPY docker-entrypoint.sh /

EXPOSE 8080

USER 1001

ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["nginx", "-c", "/tmp/nginx.conf"]
