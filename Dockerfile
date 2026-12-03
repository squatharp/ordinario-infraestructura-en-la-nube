# Imagen
FROM node:20-alpine

# Carpeta de trabajo
WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

# Puerto
EXPOSE 3000

# Comando de arranque
CMD ["npm", "start"]