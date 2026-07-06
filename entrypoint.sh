#!/bin/bash

# Ensure log files exist
touch /app/xray_access.log /app/xray_error.log
chmod 666 /app/xray_access.log /app/xray_error.log

# Start Xray core in the background
echo "Starting Xray-core..."
/usr/local/bin/xray -config /app/xray.json > /dev/null 2>&1 &

# Start Flask app in the background
echo "Starting Flask web dashboard..."
python3 /app/app.py &

# Start Nginx in the foreground to keep container alive
echo "Starting Nginx reverse proxy..."
nginx -g "daemon off;"
