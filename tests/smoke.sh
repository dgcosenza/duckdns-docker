#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="duckdns-smoke-$$"
NEG="duckdns-neg-$$"
TMPDIR="$(mktemp -d)"
MOCK_PORT=18480
MOCK_PID=""

cleanup() {
  [ -n "$MOCK_PID" ] && kill "$MOCK_PID" >/dev/null 2>&1 || true
  docker rm -f "$CTR" "$NEG" >/dev/null 2>&1 || true
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

# Ephemeral local mock DuckDNS API returning OK for /update and KO for /fail (no external image pull)
cat > "${TMPDIR}/mock.py" <<'PY'
import http.server, socketserver, sys
port = int(sys.argv[1])
class ReuseServer(socketserver.TCPServer):
    allow_reuse_address = True
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        body = b"OK" if self.path.startswith("/update") else b"KO"
        self.send_response(200)
        self.end_headers()
        self.wfile.write(body)
    def log_message(self, *a):
        pass
ReuseServer(("127.0.0.1", port), H).serve_forever()
PY

python3 "${TMPDIR}/mock.py" "${MOCK_PORT}" &
MOCK_PID=$!
sleep 1

printf 'smoke-secret-token-value\n' > "${TMPDIR}/token"
chmod 644 "${TMPDIR}/token"

API_OK="http://127.0.0.1:${MOCK_PORT}/update"
API_KO="http://127.0.0.1:${MOCK_PORT}/fail"

echo "==> Starting container with read-only rootfs and TOKEN_FILE"
docker run -d --name "$CTR" --network host \
  --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${TMPDIR}/token:/run/secrets/duckdns_token:ro" \
  -e SUBDOMAINS="example-host" \
  -e INTERVAL="15" \
  -e UPDATE_IP="ipv4" \
  -e DUCKDNS_API_URL="${API_OK}" \
  "$IMAGE" >/dev/null

echo "==> Waiting for Docker HEALTHCHECK status=healthy"
for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

echo "==> Verifying non-root execution (UID 1000) and zero secret leakage in logs"
[ "$(docker exec "$CTR" id -u)" = "1000" ]
if docker logs "$CTR" 2>&1 | grep "smoke-secret-token-value" >/dev/null; then
  echo "ERROR: token leaked in container logs!" >&2
  exit 1
fi

echo "==> Negative healthcheck test (API returning KO)"
docker run -d --name "$NEG" --network host \
  --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${TMPDIR}/token:/run/secrets/duckdns_token:ro" \
  -e SUBDOMAINS="example-host" \
  -e INTERVAL="15" \
  -e UPDATE_IP="ipv4" \
  -e DUCKDNS_API_URL="${API_KO}" \
  "$IMAGE" >/dev/null
sleep 4
if docker exec "$NEG" /usr/local/bin/duckdns-healthcheck; then
  echo "ERROR: healthcheck unexpectedly passed when API returned KO!" >&2
  exit 1
fi
echo "==> DuckDNS smoke test PASSED."
