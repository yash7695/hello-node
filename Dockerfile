# Use official Node image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies (none here, but keep pattern)
COPY package*.json ./
RUN npm ci --only=production || true

# Copy source
COPY . .

# Expose port and start
ENV PORT=3000
EXPOSE 3000
CMD ["node", "index.js"]

