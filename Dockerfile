FROM alpine:3.25.0@sha256:c0842bd71f735671dfed8716632d34c9774e108e836aaae37b7109f30ad238e1 AS certs

FROM scratch

COPY lancache-dns-sync /lancache-dns-sync
COPY --from=certs /etc/ssl/certs /etc/ssl/certs

ENTRYPOINT ["/lancache-dns-sync"]
