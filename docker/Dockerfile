# C++ development image: compiler, debugger, analysis tools and a ready zsh terminal
FROM debian:13-slim

ARG USERNAME=cppuser
ARG USER_UID=1000
ARG USER_GID=$USER_UID
ARG ZSH_AUTOSUGGESTIONS_VERSION=v0.7.1
ARG ZSH_SYNTAX_HIGHLIGHTING_VERSION=0.8.0

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    ccache \
    clang-format \
    clang-tidy \
    cmake \
    command-not-found \
    curl \
    gdb \
    git \
    less \
    libboost-all-dev \
    locales \
    nano \
    ninja-build \
    openssh-client \
    sudo \
    valgrind \
    zsh \
    && rm -rf /var/lib/apt/lists/*

# UTF-8 locale, or zsh and gdb garble non-ASCII text
RUN sed -i 's/^# *\(en_US.UTF-8\)/\1/' /etc/locale.gen && locale-gen
ENV LANG=en_US.UTF-8

# non-root user with sudo; visudo fails the build if the rule is not valid
RUN groupadd --gid "$USER_GID" "$USERNAME" && \
    useradd --uid "$USER_UID" --gid "$USER_GID" -ms /bin/zsh "$USERNAME" && \
    echo "$USERNAME ALL=(root) NOPASSWD:ALL" > "/etc/sudoers.d/$USERNAME" && \
    chmod 0440 "/etc/sudoers.d/$USERNAME" && \
    visudo -c && \
    mkdir -p /workspace /commandhistory && \
    chown "$USERNAME:$USERNAME" /workspace /commandhistory

USER $USERNAME

# Oh My Zsh with suggestions and syntax highlighting
RUN git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh && \
    git clone --depth 1 --branch "$ZSH_AUTOSUGGESTIONS_VERSION" \
        https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions && \
    git clone --depth 1 --branch "$ZSH_SYNTAX_HIGHLIGHTING_VERSION" \
        https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
COPY --chown=$USERNAME:$USERNAME docker/zshrc /home/$USERNAME/.zshrc

ENV SHELL=/bin/zsh
WORKDIR /workspace
CMD ["/bin/zsh"]
