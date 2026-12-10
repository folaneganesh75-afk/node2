FROM node:22-alpine

WORKDIR /app

# Update Alpine Security Packages
RUN apk update && apk upgrade --no-cache

# Copy Dependency Files
COPY package.json package-lock.json ./

# Install Production Dependencies
RUN npm ci --omit=dev --no-audit --no-fund 
    && npm cache clean --force 
    && chown -R node:node /app

# Copy Application Files
COPY --chown=node:node app.js ./
COPY --chown=node:node index.js ./
COPY --chown=node:node index.html ./

# Environment Variables
ENV NODE_ENV=production
ENV PORT=3000

# Run as Non-Root User
USER node

# Expose Application Port
EXPOSE 3000

# Docker Health Check
HEALTHCHECK --interval=30s 
    --timeout=5s 
    --start-period=15s 
    --retries=3 
    CMD node -e "fetch('http://127.0.0.1:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

# Start Node.js Application
CMD ["node", "index.js"]
