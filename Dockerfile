FROM 416670754337.dkr.ecr.eu-west-2.amazonaws.com/ci-node-runtime-24:node-24-1.1.0

ARG MARKDOWNLINT_CLI_VERSION=0.17.0

RUN  dnf upgrade -y \
  && dnf update \
  && dnf install -y findutils-1:4.8.0 file-5.39 make-1:4.3 \
  && dnf clean all \
  && npm install markdownlint-cli2@"${MARKDOWNLINT_CLI_VERSION}" --global

LABEL base.image="ci-node-runtime-24:node-24-1.1.0" \
  repostory.name="ci-markdownlint-task"

ENTRYPOINT [ "/bin/bash" ]
