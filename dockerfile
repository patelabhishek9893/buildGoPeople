FROM golang:latest

# Install required packages (fixed duplicates, added locales + ssh)
RUN apt-get update && apt-get install -y \
    locales \
    bash-completion \
    git \
    openssh-client \
    ca-certificates \
    curl \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Generate UTF-8 locale
RUN sed -i 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && \
    locale-gen

# Set locale environment
ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

# Enable bash completion system-wide
RUN echo 'source /usr/share/bash-completion/bash_completion' >> /etc/bash.bashrc

# Configure SSH (permissions + known_hosts)
RUN mkdir -p /root/.ssh && chmod 700 /root/.ssh
COPY id_ed25519 /root/.ssh/id_ed25519
COPY id_ed25519.pub /root/.ssh/id_ed25519.pub
RUN chmod 600 /root/.ssh/id_ed25519 && \
    chmod 644 /root/.ssh/id_ed25519.pub && \
    ssh-keyscan github.com >> /root/.ssh/known_hosts

# Workspace
WORKDIR /workspace

# Git identity
RUN git config --global user.email "patelabhishek9893@gmail.com" && \
    git config --global user.name "patel abhishek"

# Clone repositories
RUN git clone git@github.com:patelabhishek9893/buildGoPeople.git && \
    git clone git@github.com:patelabhishek9893/GoPeople.git

# Correct directory casing
WORKDIR /workspace/GoPeople

ENTRYPOINT ["/bin/bash"]
