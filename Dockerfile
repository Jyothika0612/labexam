# ---------------------------
# 1) Build Stage
# ---------------------------
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy all project files
COPY . .

# Build the frontend
RUN npm run build