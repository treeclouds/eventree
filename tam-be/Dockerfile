FROM node:16

WORKDIR /var/www/tam-be

COPY package*.json ./

RUN apt-get update
RUN apt-get install -y net-tools

RUN npm install
RUN npm install pm2@latest -g

CMD ["npm", "run","start:pm2","--watch"]

EXPOSE 3000

