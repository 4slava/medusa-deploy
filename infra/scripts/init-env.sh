#!/usr/bin/env bash
# Creates /opt/medusa/.env with random secrets. Refuses to overwrite: changing
# POSTGRES_PASSWORD after first start would lock the app out of its database.
#   DOMAIN=shop.example.com ACME_EMAIL=you@example.com bash init-env.sh
set -euo pipefail
cd "$(dirname "$0")/../.."

[ ! -e .env ] || { echo ".env already exists, not touching it" >&2; exit 1; }
: "${DOMAIN:?set DOMAIN}"

secret() { openssl rand -hex 32; }

umask 077
cat > .env <<EOF
DOMAIN=${DOMAIN}
ACME_EMAIL=${ACME_EMAIL:-}
TZ=UTC
BACKEND_IMAGE=medusa-backend:none
STOREFRONT_IMAGE=medusa-storefront:none
PUBLISHABLE_KEY=
POSTGRES_USER=medusa
POSTGRES_DB=medusa
POSTGRES_PASSWORD=$(secret)
REDIS_PASSWORD=$(secret)
JWT_SECRET=$(secret)
COOKIE_SECRET=$(secret)
S3_BUCKET=
S3_REGION=
S3_ENDPOINT=
S3_FILE_URL=
S3_ACCESS_KEY_ID=
S3_SECRET_ACCESS_KEY=
SENDGRID_API_KEY=
SENDGRID_FROM=
BREVO_API_KEY=
MAIL_FROM=
MAIL_FROM_NAME=
MAIL_REPLY_TO=
SHOP_ORDERS_EMAIL=
TELEGRAM_BOT_TOKEN=
TELEGRAM_CHAT_ID=
ROZETKA_API_TOKEN=
ROZETKA_API_USER=
ROZETKA_API_PASSWORD=
ROZETKA_ORDERS_FROM=
ROZETKA_STOCK_BUFFER=
ROZETKA_STOCK_SYNC=
TURNSTILE_SITE_KEY=
TURNSTILE_SECRET_KEY=
EOF
echo "Wrote $(pwd)/.env"
