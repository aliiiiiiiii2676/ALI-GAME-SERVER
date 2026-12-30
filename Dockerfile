
FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    wget unzip ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN wget -q \
    https://github.com/godotengine/godot/releases/download/4.7.2-stable/Godot_v4.7.2-stable_linux.x86_64.zip \
    -O /tmp/godot.zip && \
    unzip /tmp/godot.zip -d /tmp/godot && \
    mv /tmp/godot/Godot_v4.7.2-stable_linux.x86_64 /usr/local/bin/godot && \
    chmod +x /usr/local/bin/godot && \
    rm -rf /tmp/godot /tmp/godot.zip

WORKDIR /app

COPY . .

EXPOSE 2456/udp

CMD ["godot", "--headless", "--path", "/app", "--script", "server.gd"]
