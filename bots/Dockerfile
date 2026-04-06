FROM node:18-alpine

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci --only=production

# Copy bot code
COPY . .

# Run as non-root user
RUN adduser -D -u 1000 appuser
USER appuser

EXPOSE 3000

CMD ["node", "discord-bot.js"]
