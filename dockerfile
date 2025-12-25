FROM golang:latest

RUN apt-get update && apt-get install -y \
    bash-completion \
    bash-completion \
    git \
    ca-certificates \
    curl \
    vim \
    && rm -rf /var/lib/apt/lists/*

RUN sed -i 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && locale-gen

ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

RUN echo 'source /usr/share/bash-completion/bash_completion' >> /etc/bash.bashrc

COPY id_ed25519 /root/.ssh/id_ed25519
COPY id_ed25519.pub /root/.ssh/id_ed25519.pub

RUN mkdir /workspace
WORKDIR /workspace

RUN git clone git@github.com:patelabhishek9893/buildGoPeople.git
RUN git clone git@github.com:patelabhishek9893/GoPeople.git

WORKDIR /workspace/Gopeople

ENTRYPOINT ["/bin/bash"]
