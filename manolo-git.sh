#!/bin/bash

# Script de automatización Git para Manolo
# Uso: ./manolo-git.sh [comando] [mensaje]

REPO_PATH="/Users/willdevp/Respositories"
CURRENT_BRANCH=$(git branch --show-current 2>/dev/null || echo "main")

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

function print_status() {
    echo -e "${GREEN}[Manolo]${NC} $1"
}

function print_error() {
    echo -e "${RED}[Error]${NC} $1"
}

function print_info() {
    echo -e "${BLUE}[Info]${NC} $1"
}

function git_status() {
    print_status "📊 Estado del repositorio:"
    git status -s
}

function git_commit() {
    if [ -z "$1" ]; then
        print_error "Necesito un mensaje de commit"
        exit 1
    fi
    
    print_status "📝 Preparando commit..."
    git add -A
    git commit -m "🤖 [Manolo] $1"
    print_status "✅ Commit realizado"
}

function git_push() {
    print_status "🚀 Enviando cambios a GitHub..."
    git push origin $CURRENT_BRANCH
    print_status "✅ Push completado"
}

function git_sync() {
    print_status "🔄 Sincronizando con GitHub..."
    git pull origin $CURRENT_BRANCH --rebase
    print_status "✅ Sincronización completa"
}

function git_new_branch() {
    if [ -z "$1" ]; then
        print_error "Necesito un nombre de branch"
        exit 1
    fi
    
    print_status "🌿 Creando nueva branch: $1"
    git checkout -b $1
    print_status "✅ Branch creada y activada"
}

function git_setup() {
    print_status "🔧 Configurando Git..."
    read -p "Ingresa tu nombre de usuario de GitHub: " github_user
    read -p "Ingresa tu email de GitHub: " github_email
    
    git config --global user.name "$github_user"
    git config --global user.email "$github_email"
    git config --global init.defaultBranch main
    git config --global pull.rebase true
    
    print_status "✅ Git configurado correctamente"
}

# Main
case "$1" in
    status)
        git_status
        ;;
    commit)
        git_commit "$2"
        ;;
    push)
        git_push
        ;;
    sync)
        git_sync
        ;;
    branch)
        git_new_branch "$2"
        ;;
    deploy)
        git_commit "$2"
        git_push
        ;;
    setup)
        git_setup
        ;;
    *)
        echo "Uso: $0 {status|commit|push|sync|branch|deploy|setup} [argumentos]"
        echo ""
        echo "Comandos disponibles:"
        echo "  status          - Ver estado del repositorio"
        echo "  commit [msg]    - Hacer commit con mensaje"
        echo "  push            - Enviar cambios a GitHub"
        echo "  sync            - Sincronizar con GitHub"
        echo "  branch [name]   - Crear nueva branch"
        echo "  deploy [msg]    - Commit + Push automático"
        echo "  setup           - Configurar Git inicialmente"
        exit 1
esac