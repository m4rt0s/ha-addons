#!/bin/sh
set -e
OPT=/data/options.json

get() { jq -r --arg k "$1" '.[$k] // "" | tostring' "$OPT"; }

# Empty options are not exported, so YTGate uses its own defaults.
v="$(get relay_doh)";       [ -n "$v" ] && export RELAY_DOH="$v"
v="$(get relay_countries)"; [ -n "$v" ] && export RELAY_COUNTRIES="$v"

# Separate web listener for the Home Assistant panel (Ingress). The web UI is
# also served on port 80 to any Host that is not a YouTube domain.
export LISTEN_WEB=":8099"
export DATA_DIR=/data

if [ -n "${RELAY_DOH:-}" ]; then echo "YTGate: relay discovery by DoH on"; else echo "YTGate: relay discovery off (manual relays only)"; fi
exec /usr/local/bin/ytgate
