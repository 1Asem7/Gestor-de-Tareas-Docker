# Etapa 1: Construcción
FROM node:18-alpine AS builder

WORKDIR /app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm ci --only=production

# Etapa 2: Producción (imagen final optimizada)
FROM node:18-alpine

WORKDIR /app

# Copiar las dependencias instaladas desde la etapa anterior
COPY --from=builder /app/node_modules ./node_modules

# Copiar los archivos de la aplicación
COPY package*.json ./
COPY server.js ./
COPY public ./public

# Crear directorio para las tareas
RUN mkdir -p /app/data

# Establecer variables de entorno
ENV NODE_ENV=production

# Exponer el puerto
EXPOSE 3000

# Healthcheck
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# Comando para ejecutar la aplicación
CMD ["node", "server.js"]
