#!/usr/bin/env bash
set -euo pipefail

# Charge les variables du .env à la racine du dépôt
set -a
source "$(dirname "$0")/../../.env"
set +a

kubectl create secret generic keycloak-db -n collector-auth \
  --from-literal=POSTGRES_USER="$POSTGRES_USER" \
  --from-literal=POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl create secret generic keycloak-admin -n collector-auth \
  --from-literal=KC_BOOTSTRAP_ADMIN_USERNAME="$KEYCLOAK_ADMIN" \
  --from-literal=KC_BOOTSTRAP_ADMIN_PASSWORD="$KEYCLOAK_ADMIN_PASSWORD" \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl create secret generic rabbitmq-credentials -n collector-messaging \
  --from-literal=RABBITMQ_DEFAULT_USER="$RABBITMQ_USER" \
  --from-literal=RABBITMQ_DEFAULT_PASS="$RABBITMQ_PASSWORD" \
  --dry-run=client -o yaml | kubectl apply -f -