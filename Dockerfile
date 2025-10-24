FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --production --no-audit --ignore-scripts
COPY . .
# Assuming server.js is the entrypoint, but no start script is defined.
# Add a start script to package.json if it doesn't exist.
# Example: "start": "node server.js"
# If a start script exists, use it.
# RUN npm run build # If a build script exists, run it here.
# If no build script, assume no build step is needed.

FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
EXPOSE 3000
CMD ["node", "server.js"]
