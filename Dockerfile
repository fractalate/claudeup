FROM debian

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        bubblewrap \
        build-essential \
        ca-certificates \
        curl \
        git \
        ripgrep \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /root

RUN curl -fsSL https://claude.ai/install.sh | HOME=/ bash

RUN echo 'export PATH="/.local/bin:$PATH"' >> /etc/profile

CMD ["bash", "-l"]
