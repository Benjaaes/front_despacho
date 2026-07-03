#!/bin/sh
# Generate env-config.js dynamically using environment variables
echo "window.ENV_VENTAS = '${API_VENTAS_URL}';" > /usr/share/nginx/html/env-config.js
echo "window.ENV_DESPACHOS = '${API_DESPACHOS_URL}';" >> /usr/share/nginx/html/env-config.js

# Start Nginx in the foreground
exec nginx -g "daemon off;"
