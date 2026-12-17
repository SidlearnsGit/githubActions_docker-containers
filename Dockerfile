FROM node:16

ENV MONGODB_CONNECTION_PROTOCOL mongodb+srv
ENV MONGODB_DB_NAME gha-demo1
ENV MONGODB_CLUSTER_ADDRESS mymongocluster.wtrsq33.mongodb.net
ENV MONGODB_USERNAME nadhannagarusridhar_db_user
ENV MONGODB_PASSWORD vxi05nkf6U9HPO4C

WORKDIR /app

COPY package*.json .

RUN npm install

COPY . .

CMD ["npm", "start"]