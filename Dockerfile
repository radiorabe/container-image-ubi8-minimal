FROM registry.access.redhat.com/ubi8/ubi-minimal:1797315552@sha256:64314574ef27a82547752fb0a2a3512658eb4ead9a7367368b2be4432f771097

LABEL maintainer="Radio Bern RaBe"

# Add RaBe CA trust anchor
COPY rabe/rabe-ca.crt /etc/pki/ca-trust/source/anchors/

RUN    update-ca-trust extract \
       # ensure we have everything available from repos \
    && microdnf update -y \
    && microdnf clean all
