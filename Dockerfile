FROM node:20-alpine

WORKDIR /app

COPY package.json pnpm-lock.yaml* ./

RUN corepack enable && corepack prepare pnpm@latest --activate
RUN pnpm install

COPY . .

# Ganti expose ke 3001
EXPOSE 3001

# Jalankan Vite di port 3001
CMD ["pnpm", "dev", "--host", "--port", "3001"]
