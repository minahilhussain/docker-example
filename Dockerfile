#########################################
# Stage 1: Build the TypeScript project #
#########################################

# Use Node.js 18 image as the base for building
FROM node:18 AS builder

# Set working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json first
# (This allows Docker to cache npm install if dependencies don’t change)
COPY package*.json ./

# Install all dependencies (including devDependencies)
RUN npm install

# Copy TypeScript config and source code
COPY tsconfig.json ./
COPY src ./src

# Compile TypeScript → JavaScript (output goes into /dist)
RUN npm run build


#########################################
# Stage 2: Create the production image  #
#########################################

# Use Node.js 18 again (lighter layer for runtime)
FROM node:18

# Set working directory
WORKDIR /app

# Copy only package.json & package-lock.json again
# (We don’t want devDependencies here)
COPY package*.json ./

# Install only production dependencies
RUN npm install --only=production

# Copy compiled JavaScript from builder stage
COPY --from=builder /app/dist ./dist

# Expose port 4000 (the port Express listens on)
EXPOSE 4000

# Define the command to run the app
CMD ["node", "dist/index.js"]
