FROM node:20

WORKDIR /app

COPY  ./package.json ./

COPY  ./package-lock.json ./

RUN   npm ci

COPY   ./src/app.js ./src/

COPY   ./src/server.js ./src/

ARG APP_VERSION

ENV APP_VERSION=$APP_VERSION

EXPOSE    3000

CMD ["npm", "start" ]