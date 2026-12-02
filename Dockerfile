FROM node:22-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies only
RUN npm ci --omit=dev

# Copy application files
COPY app.js ./
COPY index.js ./
COPY index.html ./

# Application port
EXPOSE 3000

# Start application
CMD ["npm", "start"]