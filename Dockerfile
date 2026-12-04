FROM node:22-bookworm-slim AS build
WORKDIR /app
COPY websites/package.json websites/package-lock.json ./
RUN npm ci
COPY websites/ ./
RUN npm run build

FROM nginx:1.27-alpine
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
