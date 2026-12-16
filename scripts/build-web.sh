#!/usr/bin/env bash
set -euo pipefail

: "${SUPABASE_URL:?Set SUPABASE_URL in Vercel}"
: "${SUPABASE_ANON_KEY:?Set the public Supabase anon or publishable key in Vercel}"

if ! command -v flutter >/dev/null; then
  sdk="$(mktemp -d)/flutter"
  git clone --depth 1 --branch 3.50.2 https://github.com/flutter/flutter.git "$sdk"
  export PATH="$sdk/bin:$PATH"
fi

flutter pub get --enforce-lockfile
flutter build web --release --no-pub \
  --dart-define="SUPABASE_URL=$SUPABASE_URL" \
  --dart-define="SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY"
