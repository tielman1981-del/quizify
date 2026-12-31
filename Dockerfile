FROM node:20-alpine
RUN apk add --no-cache unzip
WORKDIR /app
COPY Family_Quiz_Night_Complete.zip /tmp/game.zip
RUN unzip -q /tmp/game.zip -d /app
ENV PORT=10000
CMD ["node", "server.js"]
