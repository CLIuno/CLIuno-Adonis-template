FROM node:24-alpine

# Install pnpm
RUN npm install -g pnpm

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Copy pnpm-lock.yaml
COPY pnpm-lock.yaml pnpm-workspace.yaml ./

# Install dependencies
RUN pnpm install

# Copy the rest of the application code
COPY . .

# Build the application
RUN pnpm build

# Run the compiled app; it reads .env and keeps its database next to itself
WORKDIR /app/build
RUN cp /app/.env.production .env && mkdir -p tmp

# Listen outside the container, not just on its own localhost
ENV HOST=0.0.0.0

# Expose the port on which the server will run
EXPOSE 3000

# APP_KEY is required: docker run -e APP_KEY=...
CMD ["sh", "-c", "node ace.js migration:run --force && exec node bin/server.js"]
