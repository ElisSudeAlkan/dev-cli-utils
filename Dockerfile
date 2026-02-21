FROM python:3.11-slim

ARG REPO_URL="https://github.com/ElisSudeAlkan/dev-cli-utils.git"
ARG REPO_REF="main"

WORKDIR /app

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch ${REPO_REF} ${REPO_URL} repo

WORKDIR /app/repo

CMD ["bash"]