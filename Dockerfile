FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/gsmlg-dev/caddy-admin-ui@main \
    --with github.com/porech/caddy-maxmind-geolocation 

FROM caddy:latest

LABEL org.opencontainers.image.source="https://github.com/thechinx/caddy-cf-geo"
LABEL org.opencontainers.image.description="Custom Caddy with Cloudflare + Admin UI + MaxMind"
LABEL org.opencontainers.image.version="${CADDY_VERSION}"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
COPY Caddyfile /etc/caddy/Caddyfile


