#!/bin/sh
set -e

echo "[ENTRY] Starting C daemon (osal_demo)..."
/app/capp/osal_demo &
DAEMON_PID=$!

# Đợi socket xuất hiện (tối đa ~2 giây)
for i in $(seq 1 20); do
    if [ -S /tmp/gpio_sim.sock ]; then
        echo "[ENTRY] Socket /tmp/gpio_sim.sock is ready."
        break
    fi
    echo "[ENTRY] Waiting for /tmp/gpio_sim.sock ..."
    sleep 0.1
done

echo "[ENTRY] Starting Python gRPC server..."
python /app/server.py

echo "[ENTRY] Python server exited, stopping C daemon..."
kill "$DAEMON_PID" 2>/dev/null || true
