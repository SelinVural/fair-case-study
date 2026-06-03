# Fair Case Study

React ile oluşturulmuş, Docker üzerinde çalışan bir Hello World uygulaması.

---

## 📁 Proje Yapısı

```
fair-case-study/
├── public/
│   └── index.html                        → React mount noktası
├── src/
│   ├── App.js                            → Ana bileşen
│   ├── App.css                           → Stiller
│   ├── index.js                          → Giriş noktası
│   └── index.css                         → Global reset
├── .github/
│   └── workflows/
│       └── docker-publish.yml            → CI/CD pipeline
├── Dockerfile                            → Multi-stage build
├── .dockerignore
└── README.md
```

---

## 🚀 Yerel Geliştirme

```bash
npm install
npm start
```

Tarayıcıda `http://localhost:3000` açılır.

---

## 🐳 Docker ile Çalıştırma

```bash
# Build
docker build -t hello-world-react .

# Çalıştır
docker run -d -p 8080:80 --name hello-world hello-world-react

# Aç
# http://localhost:8080
```

> Dockerfile multi-stage build kullanır:
> - **Stage 1 (builder):** Node.js ile `npm run build` çalışır
> - **Stage 2 (serve):** Sadece `build/` klasörü nginx'e kopyalanır
>
> Final image boyutu ~25MB civarındadır.

---

## ⚙️ GitHub Actions ile CI/CD

`main` branch'e her push'ta image otomatik build edilip Docker Hub'a gönderilir.

### 1. Docker Hub Token Oluştur

1. [hub.docker.com](https://hub.docker.com) → **Account Settings** → **Security**
2. **New Access Token** → `Read & Write` izni → Token'ı kopyala

### 2. GitHub Secrets Ekle

Repo: **Settings → Secrets and variables → Actions → New repository secret**

| Secret Adı | Değer |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub kullanıcı adın |
| `DOCKERHUB_TOKEN` | Oluşturduğun Access Token |

### 3. Push et, pipeline çalışsın

```bash
git add .
git commit -m "initial commit"
git push origin main
```

### Oluşan Tag'ler

```
<kullanıcıadın>/hello-world:latest
<kullanıcıadın>/hello-world:<commit-sha>
```

### Docker Hub'dan Çalıştır

```bash
docker run -d -p 8080:80 <kullanıcıadın>/hello-world:latest
```
