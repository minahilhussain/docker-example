# 🚀 Express + TypeScript + Docker Starter

This is a minimal **Express.js** application written in **TypeScript** and containerized with **Docker**.  
It’s a simple starter project to learn how to set up Node.js apps with TypeScript, and run them inside Docker.

---

## 📦 Features
- ⚡ Express.js server
- 📘 Written in TypeScript
- 🔄 Nodemon for hot reloading in development
- 🐳 Dockerfile with multi-stage build (small production image)
- 📂 Clean project structure with `.gitignore` and `.dockerignore`

---

## 📂 Project Structure
```
├── src/
│ └── index.ts # Express server entry
├── package.json
├── tsconfig.json
├── Dockerfile
├── .dockerignore
├── .gitignore
└── README.md
```

---

## 🛠️ Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/your-username/docker-app.git
cd docker-app
```

2. Install dependencies
```
npm install
```

3. Run in development (hot reload)
```
npm run dev
```

4. Build TypeScript → JavaScript
```
npm run build
```

5. Run compiled app
```
npm start
```

🐳 Running with Docker

1. Build Docker image
```
docker build -t docker-app .
```

2. Run container
```
docker run -p 4000:3000 docker-app
```

⚡ Using Docker Compose (Optional)
run:
```
docker-compose up --build
```