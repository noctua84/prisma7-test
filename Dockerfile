FROM node:24 AS builder
LABEL authors="Markus Möller"

WORKDIR /app

COPY package*.json ./
COPY prisma ./prisma/

RUN npm ci

RUN npx prisma generate

COPY . .

RUN npm run build

FROM node:24-alpine

WORKDIR /app

COPY --from=builder /app/node_modules ./node_modules
# COPY --from=builder /app/dist ./dist
COPY --from=builder /app/prisma ./prisma

# CMD ["node", "dist/index.js"]