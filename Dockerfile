FROM alpine:latest
RUN apk add --no-cache curl tar libicu-dev bash
WORKDIR /actions-runner
RUN curl -o runner.tar.gz -L https://github.com/actions/runner/releases/download/v2.316.1/actions-runner-linux-arm64-2.316.1.tar.gz && \
    tar xzf runner.tar.gz
CMD ["/bin/bash", "-c", "./config.sh --url https://github.com/shadybnyhany458-a11y/Godzilla-Engine- --token $RUNNER_TOKEN --unattended && ./run.sh"]
y

