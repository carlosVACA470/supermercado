FROM node:22-alpine

WORKDIR /app

# Install dependencies first for better layer caching
COPY package.json ./
COPY server/package.json ./server/
COPY client/package.json ./client/

RUN npm install --prefix server --omit=dev && npm install --prefix client

# Copy source and build production frontend
COPY server ./server
COPY client ./client
RUN npm run build

ENV NODE_ENV=production
ENV PORT=3001
EXPOSE 3001

CMD ["node", "server/index.js"]
