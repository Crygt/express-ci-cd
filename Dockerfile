# Imagen base
FROM node:18-alpine

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar dependencias
COPY app/package*.json ./

# Instalar solo dependencias de producción
RUN npm install --only=production

# Copiar el código
COPY app .

# Puerto que expone la app
EXPOSE 3000

# Variables de entorno
ENV NODE_ENV=production

# Comando de arranque
CMD ["npm", "start"]
