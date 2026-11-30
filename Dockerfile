# syntax=docker/dockerfile:1
FROM node:22.22.2-alpine
WORKDIR /usr/src/app
COPY package.json ./
RUN --mount=type=cache,target=/root/.npm npm install
COPY . .
RUN npm run build
ENV NODE_ENV=production
USER node
EXPOSE 3000
CMD ["npm", "start"]
