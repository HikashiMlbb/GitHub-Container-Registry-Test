FROM node:lts-slim
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
USER node
EXPOSE 8000
ENTRYPOINT [ "node", "index.js" ]

LABEL org.opencontainers.image.source=https://github.com/HikashiMlbb/GitHub-Container-Registry-Test
