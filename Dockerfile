# Gunakan image Node.js versi 18
FROM node:18

# Tentukan direktori kerja di dalam container
WORKDIR /app

# Salin file package.json dan package-lock.json
COPY package*.json ./

# Install dependency
RUN npm install

# Salin semua file project ke dalam container
COPY . .

# Tentukan port yang akan digunakan
EXPOSE 3000

# Jalankan aplikasi
CMD ["node", "server.js"]
