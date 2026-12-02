FROM node:22-alpine

WORKDIR /app

# Update Alpine OS packages
RUN apk update && apk upgrade --no-cache

# Update npm
RUN npm install -g npm@latest

# Copy package files
COPY package.json package-lock.json ./

# Install production dependencies
RUN npm install --omit=dev --no-audit --no-fund

# Copy application files
COPY app.js ./
COPY index.js ./
COPY index.html ./

ENV NODE_ENV=production

EXPOSE 3000

# Docker Health Check
HEALTHCHECK --interval=30s \
            --timeout=5s \
            --start-period=15s \
            --retries=3 \
 CMD node -e "fetch('http://127.0.0.1:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

CMD ["npm", "start"]