FROM public.ecr.aws/amazonlinux/amazonlinux:2023-minimal

COPY aws-emulator-x86_64.rpm /tmp/e.rpm

RUN set -eux; \
    rpm -K --nosignature /tmp/e.rpm; \
    rpm -i --nosignature /tmp/e.rpm; \
    rm -f /tmp/e.rpm

ENTRYPOINT ["aws-emulator","-b","0.0.0.0"]
