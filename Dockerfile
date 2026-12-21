# GATEKEEPER: imagen base obsoleta a propósito para demostrar el bloqueo de Trivy
# Etapa de compilación
FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY src ./src

# Etapa de ejecución productiva
FROM node:14-alpine
ENV NODE_ENV=production
WORKDIR /app
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/src ./src
COPY package.json ./
USER node
EXPOSE 3000
CMD ["node", "src/index.js"]
