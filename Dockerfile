# Use official Node.js LTS image
FROM node:18-alpine

WORKDIR /app

# Copy package files and install dependencies first for caching
COPY package*.json ./
RUN npm install --production

# Copy rest of the application
COPY . .

EXPOSE 3000

CMD ["npm", "start"]
