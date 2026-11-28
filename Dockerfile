# syntax=docker/dockerfile:1

ARG NODE_VERSION=22.22.2

FROM node:${NODE_VERSION}-alpine

ENV NODE_ENV=development

WORKDIR /usr/src/app

# Copy dependency manifests
COPY package.json ./

# Install dependencies
RUN --mount=type=cache,target=/root/.npm \
  npm install && \
  chown -R node:node /usr/src/app

# Non-root user
USER node

# Copy source
COPY --chown=node:node . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
