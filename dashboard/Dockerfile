FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

RUN adduser -D -u 1000 appuser
USER appuser

EXPOSE 3001

CMD ["node", "lead-dashboard.js"]
