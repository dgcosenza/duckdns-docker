#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="/tmp/duckdns.state"
PID_FILE="/tmp/duckdns.pid"

[ -r "${PID_FILE}" ] || exit 1
PID="$(tr -d '\r\n' < "${PID_FILE}")"
[ -n "${PID}" ] && kill -0 "${PID}" 2>/dev/null || exit 1

[ -r "${STATE_FILE}" ] || exit 1
status=""
timestamp=""
interval="300"
while IFS='=' read -r k v; do
  case "$k" in
    status) status="$v" ;;
    timestamp) timestamp="$v" ;;
    interval) interval="$v" ;;
  esac
done < "${STATE_FILE}"

[ "${status}" = "OK" ] || exit 1
now="$(date -u +%s)"
max_age=$(( interval * 2 + 60 ))
[ $(( now - timestamp )) -le "${max_age}" ] || exit 1
exit 0
