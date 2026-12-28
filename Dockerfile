FROM node:22-slim
WORKDIR /workspace
COPY ./package*.json ./
RUN npm ci --omit=dev

COPY src src
ENTRYPOINT ["src/cli.js"]
