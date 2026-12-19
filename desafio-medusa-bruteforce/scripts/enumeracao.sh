#!/usr/bin/env bash
#
# enumeracao.sh - Reconhecimento do alvo no laboratório (Kali -> Metasploitable 2)
# USO EXCLUSIVO EM AMBIENTE AUTORIZADO / CONTROLADO.
#
# Uso: ./enumeracao.sh <IP_ALVO>
set -euo pipefail

ALVO="${1:-10.0.0.20}"
OUT="logs"
mkdir -p "$OUT"

echo "[*] Descobrindo hosts ativos na rede..."
nmap -sn 10.0.0.0/24 | tee "$OUT/hosts_ativos.log"

echo "[*] Varredura de serviços no alvo $ALVO (FTP/SMB/HTTP)..."
nmap -sV -p 21,80,139,445 "$ALVO" | tee "$OUT/servicos.log"

echo "[*] Enumerando usuários via SMB (enum4linux)..."
if command -v enum4linux >/dev/null 2>&1; then
    enum4linux -U "$ALVO" | tee "$OUT/usuarios_smb.log"
else
    echo "    enum4linux não encontrado; tentando script nmap smb-enum-users..."
    nmap --script smb-enum-users -p 445 "$ALVO" | tee "$OUT/usuarios_smb.log"
fi

echo "[+] Enumeração concluída. Resultados em ./$OUT/"
