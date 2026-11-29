# Node.js 20-as image
FROM node:20

# konténeren belül létrehoz egy app mappát
WORKDIR /app

# Csomagfüggőségek másolása
COPY package*.json ./

# npm csomagok telepítése (Vue + Vite)
RUN npm ci

# Projektfájlok másolása
COPY . .

# Vite port
EXPOSE 5173

# Vue alkalmazás indítása
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]