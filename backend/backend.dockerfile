FROM node:20

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy Prisma files (schema and config)
COPY prisma ./prisma
COPY prisma.config.ts ./

# Copy the rest of the application
COPY . .

EXPOSE 6000

# Generate Prisma Client at runtime and then start the app
CMD npx prisma generate && node index.js