#!/usr/bin/env bash
set -euo pipefail

: "${SSH_PASSWORD:?Set SSH_PASSWORD in the environment or .env file}"

if ! id amir >/dev/null 2>&1; then
  echo "User amir was not created in the image." >&2
  exit 1
fi

echo "amir:${SSH_PASSWORD}" | chpasswd

mkdir -p /run/sshd /var/lib/docker
ssh-keygen -A

# Docker daemon runs inside this container. The host must allow privileged containers.
dockerd --host=unix:///var/run/docker.sock &
DOCKERD_PID=$!

# Wait briefly for the Docker daemon; don't block SSH startup if the host disallows it.
for _ in $(seq 1 30); do
  if docker info >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

exec /usr/sbin/sshd -D -e
