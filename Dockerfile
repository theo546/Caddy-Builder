FROM caddy:builder-alpine AS builder

RUN xcaddy build latest \
    --with github.com/mholt/caddy-l4@master \
    --with github.com/patrickeasters/caddy-random-delay@main \
    --with github.com/caddyserver/transform-encoder@master \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@main \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@main \
    --with github.com/hslatman/caddy-crowdsec-bouncer/layer4@main \
    --with github.com/caddyserver/replace-response@master \
    --with github.com/mholt/caddy-ratelimit@master \
    --with github.com/caddyserver/cache-handler@master \
    --with github.com/darkweak/storages/simplefs/caddy@main

FROM caddy:alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
