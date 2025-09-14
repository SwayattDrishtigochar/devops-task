# Use the official Node.js runtime as the base image
# Alpine version is lightweight and secure
FROM node:18-alpine

# Set the working directory inside the container
WORKDIR /usr/src/app

# Copy package.json and package-lock.json (if available)
# This is done before copying the rest of the code to leverage Docker layer caching
# If dependencies haven't changed, Docker can reuse the cached layer
COPY package*.json ./

# Install dependencies
# Using npm ci for faster, reliable, reproducible builds in production
RUN npm ci --only=production

# Copy the rest of the application code
COPY . .

# Create a non-root user for security
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001

# Change ownership of the app directory to the nodejs user
RUN chown -R nextjs:nodejs /usr/src/app
USER nextjs

# Expose the port that the app runs on
EXPOSE 3000

# Define the command to run the application
CMD ["npm", "start"]
