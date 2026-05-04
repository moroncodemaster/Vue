# Stage 1: Build
FROM node:20-alpine AS build-stage

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy source and build
COPY . .
RUN npx nuxi generate

# Stage 2: Serve
FROM nginx:stable-alpine AS production-stage

# Copy the static output from the build stage
# Nuxt 3 "generate" outputs to .output/public
COPY --from=build-stage /app/.output/public /usr/share/nginx/html

# Copy custom nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
