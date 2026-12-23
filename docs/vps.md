# VPS deployment

This branch uses Docker Compose and a dedicated Redis volume. The app listens on host loopback port 18765. Redis has no published port. Starting with this volume creates a fresh workspace.

On the VPS, run these commands in the checkout to generate an owner password hash and encryption key privately.

    umask 077
    touch .env
    chmod 600 .env
    docker compose build
    docker compose run --rm --no-deps app python scripts/make_secrets.py

Store the two generated settings in .env alongside APP_BASE_URL set to the public HTTPS origin. Keep the original encryption key for all upgrades. Back up .env and the Redis volume securely. Never commit either. Start with docker compose up -d and check docker compose ps.

Configure the host HTTPS proxy to forward to 127.0.0.1:18765, preserve Host, overwrite X-Vercel-Forwarded-For with the verified client IP for rate limiting, and omit query strings from access logs. Check the dashboard login and /mcp authentication before adding mailboxes. See docs/provider-oauth.md for provider settings.

To stop without deleting data use docker compose down. Avoid the -v flag.
