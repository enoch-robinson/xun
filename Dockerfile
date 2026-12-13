FROM gcr.io/distroless/cc-debian13:nonroot@sha256:147226966a55b5d45e282d5c504872f2b0abcc2ef2a3a7eba44f8e175f872bdd

ARG TARGETARCH
COPY --chmod=0555 dist/${TARGETARCH}/xun /usr/local/bin/xun

USER 65532:65532
ENTRYPOINT ["/usr/local/bin/xun"]
CMD ["run", "-c", "/etc/xun/config.json"]
