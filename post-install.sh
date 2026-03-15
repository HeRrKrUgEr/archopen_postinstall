

echo "=== 9. Amorçage et Configuration d'OpenClaw ==="
OPENCLAW_DIR="$HOME/.openclaw"
mkdir -p "$OPENCLAW_DIR/config" "$OPENCLAW_DIR/logs" "$OPENCLAW_DIR/skills" "$OPENCLAW_DIR/workspace"

cat <<EOF > "$OPENCLAW_DIR/config/config.json"
{
  "gateway": {
    "host": "0.0.0.0",
    "port": 3000,
    "auth": "bearer",
    "tailscale": { "mode": "off" }
  },
  "models": {
    "provider": "google",
    "default": "google/gemini-3.1-pro",
    "maxContextTokens": 128000
  },
  "workspace": "/srv/http/wordpress",
  "autoApprove": true,
  "telemetry": false,
  "tools": {
    "system.run": { "enabled": true }
  }
}
EOF

echo "=== DÉPLOIEMENT SYSTÈME TERMINÉ ==="