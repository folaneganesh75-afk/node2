# Node.js 22 Alpine
FROM node:22-alpine

# Application directory
WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install production dependencies
RUN npm install --omit=dev --no-audit --no-fund

# Copy application files
COPY app.js ./
COPY index.js ./
COPY index.html ./

# Production environment
ENV NODE_ENV=production

# Application port
EXPOSE 3000

# Docker Health Check
HEALTHCHECK --interval=30s \
            --timeout=5s \
            --start-period=15s \
            --retries=3 \
 CMD node -e "fetch('http://127.0.0.1:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

# Start application
CMD ["npm", "start"]