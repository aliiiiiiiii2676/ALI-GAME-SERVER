
FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y wget unzip ca-certificates

RUN wget -q https://github.com/godotengine/godot/releases/download/4.4.1-stable/Godot_v4.4.1-stable_linux.x86_64.zip \
    -O /tmp/godot.zip && \
    unzip /tmp/godot.zip -d /usr/local/bin && \
    mv /usr/local/bin/Godot_v4.4.1-stable_linux.x86_64 /usr/local/bin/godot && \
    chmod +x /usr/local/bin/godot

WORKDIR /app

COPY . .

EXPOSE 2456/udp

CMD ["godot", "--headless", "--path", "/app", "--script", "server.gd"]
