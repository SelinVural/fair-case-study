# ── Stage 1: Build ──────────────────────────────────────────
# 1. Taban imajı seçiyoruz
FROM node:18-alpine AS builder

# 2. Konteyner içinde bir klasör oluşturup oraya geçiyoruz
WORKDIR /usr/src/app

# 3. Bağımlılık dosyalarını kopyalıyoruz
COPY package*.json ./

# 4. Gerekli kütüphaneleri yüklüyoruz (build aşamasında)
RUN npm install

# 5. Projenin kalan tüm kodlarını kopyalıyoruz
COPY . .

# 6. React uygulamasını production için derliyoruz
RUN npm run build

# ── Stage 2: Serve ───────────────────────────────────────────
# Sadece build çıktısını nginx ile servis ediyoruz
FROM nginx:alpine

# Build aşamasından üretilen statik dosyaları nginx'e kopyalıyoruz
COPY --from=builder /usr/src/app/build /usr/share/nginx/html

# 6. Uygulamanın çalışacağı portu belirtiyoruz
EXPOSE 80

# 7. Konteyner ayağa kalktığında çalışacak ana komut
CMD ["nginx", "-g", "daemon off;"]
