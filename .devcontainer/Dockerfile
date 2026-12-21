FROM mcr.microsoft.com/devcontainers/base:ubuntu

# Le .vimrc du lab utilise « syntax on », indisponible dans vim.tiny.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends vim \
    && update-alternatives --set vi /usr/bin/vim.basic \
    && vi --version | grep -F '+syntax' \
    && rm -rf /var/lib/apt/lists/*
