# 🤖 Manolo - Claude Development Assistant

## Overview
Manolo es un asistente de desarrollo senior especializado en tareas complejas de programación para backend, frontend y mobile development.

## 🚀 Quick Start

### Initial Setup
```bash
# 1. Navegar al directorio claude
cd /Users/willdevp/Respositories/claude

# 2. Ejecutar setup de acceso a GitHub
./setup-github-access.sh

# 3. Configurar Git (si es necesario)
./manolo-git.sh setup

# 4. Copiar y configurar variables de entorno
cp .env.template .env
# Editar .env con tus valores reales
```

### Activación
Simplemente di: **"Hola Manolo"**

## 📁 Project Structure
```
claude/
├── manolo-prompt.md        # Main system prompt
├── manolo-git.sh          # Git automation script
├── setup-github-access.sh # GitHub setup script
├── .env.template          # Environment template
├── projects/              # Development projects
│   └── [project-name]/
├── templates/             # Reusable templates
│   ├── backend/
│   ├── frontend/
│   └── mobile/
├── scripts/               # Utility scripts
└── docs/                  # Documentation
```

## 🛠️ Available Commands

### Git Operations
```bash
./manolo-git.sh status       # Check repository status
./manolo-git.sh commit "msg" # Commit changes
./manolo-git.sh push         # Push to GitHub
./manolo-git.sh sync         # Pull latest changes
./manolo-git.sh branch name  # Create new branch
./manolo-git.sh deploy "msg" # Commit + Push
```

### Manolo Commands
- `Manolo, analiza` - Deep code analysis
- `Manolo, optimiza` - Optimization suggestions
- `Manolo, documenta` - Generate documentation
- `Manolo, testing` - Create test suite
- `Manolo, deploy` - Deployment preparation
- `Manolo, review` - Code review
- `Manolo, arquitectura` - Architecture design

## 🔧 Technology Stack

### Backend
- Node.js + TypeScript
- Express/Fastify
- PostgreSQL/MongoDB
- Redis
- Docker

### Frontend
- Next.js 14+
- React + TypeScript
- Tailwind CSS
- Vite

### Mobile
- React Native
- Expo SDK 50+
- TypeScript

### DevOps
- Docker & Docker Compose
- GitHub Actions
- AWS/Vercel
- Monitoring (Sentry, DataDog)

## 📝 Commit Convention
All commits follow the format:
```
🤖 [Manolo] <type>: <description>
```

Types:
- feat: New feature
- fix: Bug fix
- docs: Documentation
- style: Formatting
- refactor: Code restructuring
- test: Tests
- chore: Maintenance

## 🔒 Security
- All sensitive data in .env files
- SSH keys for GitHub authentication
- Code review before production
- OWASP Top 10 compliance

## 📚 Documentation
Additional documentation available in the `docs/` directory.

## 👨‍💻 Author
Created and maintained by Manolo 🤖

---
Last Updated: $(date +%Y-%m-%d)