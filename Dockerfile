```dockerfile
FROM node:22-alpine

WORKDIR /app

# Update Alpine Security Packages
RUN apk update && apk upgrade --no-cache

# Copy Dependency Files
COPY package.json package-lock.json ./

# Install Production Dependencies
RUN npm ci --omit=dev --no-audit --no-fund

# Remove npm from Runtime Image
RUN rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/bin/npm \
    /usr/local/bin/npx

# Copy Application Files
COPY app.js ./
COPY index.js ./
COPY index.html ./

# Environment Variables
ENV NODE_ENV=production
ENV PORT=3000

# Expose Application Port
EXPOSE 3000

# Docker Health Check
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD node -e "fetch('http://127.0.0.1:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

# Start Node.js Application
CMD ["node", "index.js"]
```