# Use a slim Node image for ARM64 (M4 architecture)
FROM node:20-slim

# Set where the code lives inside the Linux 'bubble'
WORKDIR /app

# Copy package files first to cache the 'npm install' layer
COPY package*.json ./

# Install dependencies inside the container
RUN npm install

# Copy the rest of the files
COPY . .

# Expose Vite's default port
EXPOSE 5173

# Run Vite with the --host flag so it's accessible from your Mac
CMD ["npm", "run", "dev", "--", "--host"]