FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install base dependencies
RUN apt-get update && \
    apt-get install -y \
      supervisor \
      xvfb \
      fluxbox \
      x11vnc \
      novnc \
      websockify \
      curl \
      wget \
      gnupg \
      tzdata \
      software-properties-common && \
    rm -rf /var/lib/apt/lists/*

# Add Opera repository and install Opera
RUN wget -qO- https://deb.opera.com/archive.key | apt-key add - && \
    add-apt-repository 'deb https://deb.opera.com/opera-stable/ stable non-free' && \
    apt-get update && \
    apt-get install -y opera-stable && \
    rm -rf /var/lib/apt/lists/*

# Copy supervisor config
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Expose noVNC port
EXPOSE 8080

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
