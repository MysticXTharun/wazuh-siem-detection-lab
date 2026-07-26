#!/usr/bin/env bash
set -euo pipefail

echo "[+] Executing curl version check"
curl --version >/dev/null
sleep 5

echo "[+] Executing wget version check"
wget --version >/dev/null

echo "[+] Auditd simulation completed"
echo "[+] Search Wazuh for rule.id:100140"
