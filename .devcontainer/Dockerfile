# =============================================================================
# GenAI Code Assist Dev Container
# =============================================================================
FROM ubuntu:24.04

# =============================================================================
# Base System Packages
# =============================================================================
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    git \
    wget \
    gnupg \
    sudo \
    jq \
    unzip \
    build-essential \
    python3 \
    python3-pip \
    python3-venv \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# Docker CLI (for container operations from within dev container)
# =============================================================================
RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc \
    && chmod a+r /etc/apt/keyrings/docker.asc \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null \
    && apt-get update \
    && apt-get install -y docker-ce-cli docker-compose-plugin \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# Create Non-Root User
# =============================================================================
ARG USERNAME=developer
ARG USER_UID=1001
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# =============================================================================
# Node.js LTS (22.x - Active LTS, support until April 2027)
# =============================================================================
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# =============================================================================
# GitLab Tools - NOT INSTALLED (optional, install manually if needed)
# Go:           wget https://go.dev/dl/go1.23.4.linux-amd64.tar.gz && sudo tar -C /usr/local -xzf go*.tar.gz
# glab:         go install gitlab.com/gitlab-org/cli/cmd/glab@main
# gitlab-runner: curl -L https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh | sudo bash && sudo apt-get install gitlab-runner
# =============================================================================

# =============================================================================
# Gen AI CLI Tools (Global Installation)
# =============================================================================

# Claude Code CLI - Anthropic's official CLI for Claude
RUN npm install -g @anthropic-ai/claude-code

# OpenAI CLI/SDK - For Codex and GPT APIs
RUN npm install -g openai

# Python AI packages (installed globally for convenience)
RUN pip3 install --break-system-packages \
    anthropic \
    openai \
    langchain \
    langchain-anthropic \
    langchain-openai

# =============================================================================
# VS Code Server Directory (fix permission issues)
# =============================================================================
RUN mkdir -p /home/$USERNAME/.vscode-server \
    && chown -R $USERNAME:$USERNAME /home/$USERNAME

# =============================================================================
# User Environment Setup
# =============================================================================
USER $USERNAME
WORKDIR /home/$USERNAME

# Create directory for VS Code profiles
RUN mkdir -p /home/$USERNAME/.vscode-profiles

# Set up npm global directory for user (avoid permission issues)
RUN mkdir -p /home/$USERNAME/.npm-global \
    && npm config set prefix "/home/$USERNAME/.npm-global"

ENV PATH="/home/$USERNAME/.npm-global/bin:${PATH}"

# =============================================================================
# Verification (runs at build time)
# =============================================================================
RUN echo "=== Build Verification ===" \
    && node --version \
    && npm --version \
    && python3 --version \
    && claude --version || echo "Claude Code CLI installed (run 'claude' to start)" \
    && echo "=== Gen AI Dev Container Ready ==="
