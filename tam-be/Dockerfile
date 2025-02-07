FROM node:18

WORKDIR /var/www/tam-be

COPY package*.json ./

RUN apt-get update && \
    apt-get install -y net-tools && \
    apt-get install -y libnode-dev && \
    rm -rf /var/lib/apt/lists/*

RUN npm install
RUN npm install @aws-sdk/lib-storage
RUN npm install pm2@latest -g

COPY ./public /var/www/tam-be/public

RUN chown -R node:node /var/www/tam-be/public

# Ensure the 'node' user has access to the 'public' directory
RUN chmod -R 777 /var/www/tam-be/public

CMD ["npm", "run", "start:pm2", "--watch"]

#CMD ["npm","run","tailwind:css"]

EXPOSE 3000
