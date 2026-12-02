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

# Set environment
ENV NODE_ENV=production

# Application port
EXPOSE 3000

# Start application
CMD ["npm", "start"]