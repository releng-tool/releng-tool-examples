# SPDX-License-Identifier: 0BSD

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

ARG LORE_INSTALL_SCRIPT=https://raw.githubusercontent.com/EpicGames/lore/main/scripts/install.sh
RUN curl -fsSL $LORE_INSTALL_SCRIPT \
    | bash -s -- --server --install-dir /usr/local/bin

CMD ["loreserver"]
