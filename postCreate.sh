#!/bin/bash

echo "🚀 Configuration de l'environnement CR465..."

# Génération des clés SSH
if [ ! -f ~/.ssh/id_rsa ]; then
    echo "🔑 Génération des clés SSH..."
    ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
    echo "✅ Clés SSH générées:"
    echo "   - Privée: ~/.ssh/id_rsa"
    echo "   - Publique: ~/.ssh/id_rsa.pub"
else
    echo "✅ Clés SSH déjà existantes"
fi

# Configuration Git
git config --global core.editor "nano"
git config --global init.defaultBranch main
git config --global user.name "Nicolas Gamache"
git config --global user.email "nicolas.gamache@etud.polymtl.ca"

# Vérifications
echo "🐳 Vérification Docker..."
docker --version 2>/dev/null || echo "Docker sera installé après rebuild"

echo ""
echo "✅ Configuration terminée!"
echo ""
echo "💡 Commandes utiles:"
echo "   - Ctrl+I : Invoquer GitHub Copilot"
echo "   - F1 : Palette de commandes"
echo ""
