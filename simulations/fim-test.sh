#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${HOME}/wazuh-fim-lab"
TEST_FILE="${LAB_DIR}/important.txt"

mkdir -p "${LAB_DIR}"
trap 'rm -f "${TEST_FILE}"' EXIT

echo "[+] Creating test file"
echo "Initial confidential data" > "${TEST_FILE}"
sleep 5

echo "[+] Modifying test file"
echo "Unauthorized modification" >> "${TEST_FILE}"
sleep 5

echo "[+] Changing permissions"
chmod 600 "${TEST_FILE}"
sleep 5

echo "[+] Deleting test file"
rm -f "${TEST_FILE}"

echo "[+] FIM simulation completed"
