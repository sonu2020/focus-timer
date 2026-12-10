FROM node:22-bookworm-slim

COPY --from=oven/bun:1 /usr/local/bin/bun /usr/local/bin/bun

RUN mkdir -p /app && chown node:node /app
WORKDIR /app

ENV PATH="/app/node_modules/.bin:${PATH}"

COPY --chown=node:node package.json bun.lock ./
USER node
RUN bun install --frozen-lockfile --ignore-scripts

COPY --chown=node:node . .

EXPOSE 5173 8787

CMD ["sh", "-c", "bun run build && exec node scripts/dev.mjs"]
