FROM node:22-bookworm-slim AS frontend
WORKDIR /build
COPY apps/frontend/package.json apps/frontend/package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY apps/frontend/ ./
RUN npm run build && test -s dist/index.html

FROM caddy:2.10-alpine
COPY --from=frontend /build/dist /srv
COPY railway/Caddyfile /etc/caddy/Caddyfile
ENV PORT=8080
RUN caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile
EXPOSE 8080
ENTRYPOINT ["caddy"]
CMD ["run","--config","/etc/caddy/Caddyfile","--adapter","caddyfile"]
