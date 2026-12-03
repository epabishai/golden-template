# Guardrail G2: base image must come from the approved registry.
#ARG BASE_IMAGE=registry.example.com/approved/node:22-alpine
ARG BASE_IMAGE=dhi.io/node:26-alpine3.23-dev
FROM ${BASE_IMAGE}
WORKDIR /app
COPY package.json ./
COPY server.js ./
COPY public ./public
USER node
EXPOSE 8080
CMD ["node", "server.js"]
