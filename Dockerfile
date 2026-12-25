ARG CADDY_VERSION=2.11.7
ARG SABLIER_PLUGIN_VERSION=v1.0.2

FROM caddy:${CADDY_VERSION}-builder AS builder

ARG SABLIER_PLUGIN_VERSION

RUN xcaddy build \
    --with github.com/sablierapp/sablier-caddy-plugin@${SABLIER_PLUGIN_VERSION} \
    --with github.com/caddy-dns/cloudflare

FROM caddy:${CADDY_VERSION}-alpine

LABEL org.opencontainers.image.title="caddy-sablier" \
      org.opencontainers.image.description="Automated multi-architecture Caddy v2 image bundled with Sablier and Cloudflare DNS plugins." \
      org.opencontainers.image.source="https://github.com/HomelessAvatar/caddy-sablier" \
      org.opencontainers.image.licenses="AGPL-3.0"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
