# Ubuntu 26.04 + SSH + Docker Engine + Docker Compose

This project builds an Ubuntu 26.04 container with:
- OpenSSH server
- User `amir` (sudo access)
- `nano`
- Docker Engine, Docker CLI, Buildx, and Docker Compose plugin

## Important platform requirement

The Docker daemon runs **inside** the container. The hosting platform must support
privileged containers (nested Docker) and allow the required kernel/cgroup features.
If Lucity Cloud does not support privileged containers, this Docker-in-Docker setup
will not work there. In that case, use a host-provided Docker socket only if Lucity
explicitly supports and documents it.

## Deploy

1. Copy `.env.example` to `.env`.
2. Set `SSH_PASSWORD` to a strong unique password. Do not commit `.env` to GitHub.
3. Build and start:

   ```bash
   docker compose up -d --build
   ```

4. Connect:

   ```bash
   ssh amir@SERVER_PUBLIC_IP -p 2222
   ```

5. Check Docker and Compose after login:

   ```bash
   docker version
   docker compose version
   sudo docker run --rm hello-world
   ```

## Security

- The password is deliberately not stored in the Dockerfile or Git repository.
- Change the example password before deployment.
- Restrict inbound TCP access to the SSH port to trusted IP addresses where possible.
- For production, prefer SSH public-key authentication and disable password login.
- The `privileged: true` setting grants broad access to the host kernel. Use only on a
  trusted platform and understand the provider's isolation model.

## Notes

This is a Docker Compose deployment project, not a prebuilt image. The hosting provider
must accept a Dockerfile/Compose project and permit privileged containers.
