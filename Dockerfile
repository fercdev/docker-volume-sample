FROM node:18-alpine

WORKDIR /app

COPY index.js package.json ./

RUN npm ci --only=production || npm i --production

VOLUME ["/data"]

EXPOSE 3000

CMD [ "node", "index.js" ]