FROM node:24-alpine AS builder
WORKDIR /app
RUN npm install -g pnpm
COPY package.json pnpm-*.yaml tsconfig.json nuxt.config.ts  ./
RUN pnpm install --frozen-lockfile
COPY components ./components
COPY interfaces ./interfaces
COPY public ./public
COPY server ./server
COPY utils ./utils
COPY app.vue ./
RUN pnpm run build

FROM node:24-alpine AS runtime
WORKDIR /app
COPY --from=builder /app/.output ./output
USER node
CMD ["node", "output/server/index.mjs"]