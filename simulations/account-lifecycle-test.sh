#!/usr/bin/env bash
set -euo pipefail

TEST_USER="soclab-test"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo."
  exit 1
fi

if id "${TEST_USER}" >/dev/null 2>&1; then
  echo "User ${TEST_USER} already exists. Stopping safely."
  exit 1
fi

cleanup() {
  if id "${TEST_USER}" >/dev/null 2>&1; then
    userdel -r "${TEST_USER}"
  fi
}
trap cleanup EXIT

echo "[+] Creating temporary user"
useradd -m -s /bin/bash "${TEST_USER}"
sleep 10

echo "[+] Adding temporary user to sudo group"
usermod -aG sudo "${TEST_USER}"
sleep 10

echo "[+] Removing temporary user"
userdel -r "${TEST_USER}"
trap - EXIT

echo "[+] Account-lifecycle simulation completed"
