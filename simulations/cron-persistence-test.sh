#!/usr/bin/env bash
set -euo pipefail

CRON_FILE="/etc/cron.d/soclab-test"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo."
  exit 1
fi

if [[ -e "${CRON_FILE}" ]]; then
  echo "${CRON_FILE} already exists. Stopping safely."
  exit 1
fi

cleanup() {
  rm -f "${CRON_FILE}"
}
trap cleanup EXIT

echo "[+] Creating harmless cron persistence simulation"
printf '%s\n' \
  '* * * * * root /usr/bin/logger -t soclab-cron "Wazuh cron persistence test"' \
  > "${CRON_FILE}"

chmod 644 "${CRON_FILE}"
sleep 10

echo "[+] Modifying cron file"
printf '%s\n' '# SOC lab modification' >> "${CRON_FILE}"
sleep 10

echo "[+] Removing cron file"
rm -f "${CRON_FILE}"
trap - EXIT

echo "[+] Cron-persistence simulation completed"
