FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --production --no-audit --ignore-scripts
COPY . .
RUN npm run build || true

FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/package*.json ./
RUN npm ci --production --no-audit --ignore-scripts
COPY . .
EXPOSE 3000
CMD ["node", "server.js"]
