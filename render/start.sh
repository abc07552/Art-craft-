#!/bin/sh
set -eu

# Render provides this external HTTPS origin for each Web Service. Allow an
# explicit custom domain to override it when one is configured in Render.
if [ -z "${PAPERCLIP_PUBLIC_URL:-}" ]; then
  : "${RENDER_EXTERNAL_URL:?Render must provide RENDER_EXTERNAL_URL}"
  export PAPERCLIP_PUBLIC_URL="$RENDER_EXTERNAL_URL"
fi

export PAPERCLIP_HOME="${PAPERCLIP_HOME:-/var/data/paperclip}"
mkdir -p "$PAPERCLIP_HOME"

# `onboard --yes --run` initializes a fresh persistent instance without a TTY
# and starts the already-configured instance on later boots. Render's PORT is
# honored by Paperclip's server; `lan` binds it on all container interfaces.
exec ./node_modules/.bin/paperclipai onboard \
  --yes \
  --bind lan \
  --run \
  --no-install-service \
  --data-dir "$PAPERCLIP_HOME"
