FROM node:18-alpine

WORKDIR /app

# Install dependencies
COPY server/package*.json ./server/
COPY client/package*.json ./client/

RUN cd server && npm install
RUN cd client && npm install

# Copy source code
COPY server ./server
COPY client ./client

# Build frontend
WORKDIR /app/client
RUN npm run build

WORKDIR /app

# Start backend (frontend is served as static files)
CMD ["node", "server/server.js"]
