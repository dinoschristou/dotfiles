#!/usr/bin/env bash

set -euo pipefail

VAULT_ANSIBLE_NAME="Ansible Vault"

password=$(op item get --format json "$VAULT_ANSIBLE_NAME" | jq -er '.fields[] | select(.id=="password") | .value')
if [[ -z "$password" ]]; then
  echo "Error: empty password returned for '$VAULT_ANSIBLE_NAME'" >&2
  exit 1
fi
printf '%s\n' "$password"
