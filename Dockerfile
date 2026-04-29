FROM node

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PWD=qwerty

RUN mkdir -p /app

COPY . /app

WORKDIR /app

RUN npm install

EXPOSE 5050

CMD ["node", "/app/server.js"]