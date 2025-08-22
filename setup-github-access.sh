#!/bin/bash

# GitHub Access Setup for Manolo
echo "🔐 Configuración de Acceso a GitHub para Manolo"
echo "=============================================="
echo ""

# Check for existing SSH keys
if [ -f ~/.ssh/id_ed25519 ]; then
    echo "✅ Ya tienes una clave SSH configurada"
    echo "Tu clave pública es:"
    cat ~/.ssh/id_ed25519.pub
    echo ""
    echo "📋 Copia la clave anterior y añádela a GitHub:"
    echo "   https://github.com/settings/keys"
else
    echo "⚠️  No se encontró clave SSH"
    read -p "¿Deseas generar una nueva clave SSH? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        read -p "Ingresa tu email de GitHub: " email
        ssh-keygen -t ed25519 -C "$email" -f ~/.ssh/id_ed25519 -N ""
        echo ""
        echo "✅ Clave SSH generada. Tu clave pública es:"
        cat ~/.ssh/id_ed25519.pub
        echo ""
        echo "📋 Copia la clave anterior y añádela a GitHub:"
        echo "   https://github.com/settings/keys"
        
        # Add SSH key to ssh-agent
        eval "$(ssh-agent -s)"
        ssh-add ~/.ssh/id_ed25519
    fi
fi

echo ""
echo "🔧 Configurando credenciales de Git..."

# Configure git credential helper for macOS
git config --global credential.helper osxkeychain

# Test GitHub connection
echo ""
echo "🧪 Probando conexión con GitHub..."
ssh -T git@github.com 2>&1 | grep -q "successfully"
if [ $? -eq 0 ]; then
    echo "✅ Conexión con GitHub establecida correctamente"
else
    echo "⚠️  No se pudo verificar la conexión con GitHub"
    echo "   Asegúrate de haber añadido tu clave SSH a GitHub"
fi

echo ""
echo "✨ Setup completado!"