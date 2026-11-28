#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="/tmp/duckdns.state"
PID_FILE="/tmp/duckdns.pid"

if [ -n "${TOKEN_FILE:-}" ] && [ -r "${TOKEN_FILE}" ]; then
  TOKEN="$(tr -d '\r\n' < "${TOKEN_FILE}")"
elif [ -z "${TOKEN:-}" ] && [ -r /run/secrets/duckdns_token ]; then
  TOKEN="$(tr -d '\r\n' < /run/secrets/duckdns_token)"
fi

if [ -z "${SUBDOMAINS:-}" ]; then
  echo "ERROR: SUBDOMAINS must be set (comma-separated DuckDNS subdomains)." >&2
  exit 1
fi
if [ -z "${TOKEN:-}" ]; then
  echo "ERROR: TOKEN, TOKEN_FILE, or /run/secrets/duckdns_token must be provided." >&2
  exit 1
fi

INTERVAL="${INTERVAL:-300}"
if ! [[ "${INTERVAL}" =~ ^[0-9]+$ ]] || [ "${INTERVAL}" -lt 10 ]; then
  echo "ERROR: INTERVAL must be an integer >= 10 seconds." >&2
  exit 1
fi

UPDATE_IP="${UPDATE_IP:-ipv4}"
API_URL="${DUCKDNS_API_URL:-https://www.duckdns.org/update}"
LOG_TO_FILE="${LOG_FILE:-false}"

printf '%s\n' "$$" > "${PID_FILE}"

log_msg() {
  local line
  line="$(date -u '+%Y-%m-%dT%H:%M:%SZ') $*"
  echo "${line}"
  if [ "${LOG_TO_FILE}" = "true" ] && [ -w /config ]; then
    echo "${line}" >> /config/duck.log
  fi
}

stop_requested=0
trap 'stop_requested=1' TERM INT

perform_update() {
  local extra_flag=""
  case "${UPDATE_IP}" in
    ipv4) extra_flag="-4" ;;
    ipv6) extra_flag="-6" ;;
    both|auto) extra_flag="" ;;
    *) log_msg "WARN: unknown UPDATE_IP='${UPDATE_IP}', defaulting to auto" ;;
  esac

  local resp=""
  # Pass credentials via curl config on stdin so TOKEN never appears in /proc/<pid>/cmdline.
  if resp="$(printf 'url = "%s"\ndata-urlencode = "domains=%s"\ndata-urlencode = "token=%s"\nget\n' \
      "${API_URL}" "${SUBDOMAINS}" "${TOKEN}" \
      | curl -fsS --max-time 15 ${extra_flag} -K - 2>&1)"; then
    if [ "${resp}" = "OK" ]; then
      printf 'status=OK\ntimestamp=%s\ninterval=%s\n' "$(date -u +%s)" "${INTERVAL}" > "${STATE_FILE}.tmp"
      mv -f "${STATE_FILE}.tmp" "${STATE_FILE}"
      log_msg "DuckDNS update succeeded for domains=${SUBDOMAINS} (response=OK)."
      return 0
    fi
  fi

  printf 'status=FAIL\ntimestamp=%s\ninterval=%s\n' "$(date -u +%s)" "${INTERVAL}" > "${STATE_FILE}.tmp"
  mv -f "${STATE_FILE}.tmp" "${STATE_FILE}"
  log_msg "ERROR: DuckDNS update failed for domains=${SUBDOMAINS} (response=${resp:-network_error})."
  return 1
}

log_msg "Starting DuckDNS updater (domains=${SUBDOMAINS}, interval=${INTERVAL}s, update_ip=${UPDATE_IP})."

while [ "${stop_requested}" -eq 0 ]; do
  perform_update || true
  elapsed=0
  while [ "${elapsed}" -lt "${INTERVAL}" ] && [ "${stop_requested}" -eq 0 ]; do
    sleep 1
    elapsed=$((elapsed + 1))
  done
done

log_msg "Shutdown signal received; exiting cleanly."
