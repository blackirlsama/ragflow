#!/bin/sh
set -eu
if grep -q 'client_body_temp_path /tmp/body;' nginx.conf; then
  exit 0
fi
sed -i -e '/^user /d' -e 's|/var/run/nginx.pid|/tmp/nginx.pid|' \
  -e 's|/var/log/nginx/error.log|stderr|' -e 's|/var/log/nginx/access.log|/dev/stdout|' \
  -e '/^http {/a\    client_body_temp_path /tmp/body; proxy_temp_path /tmp/proxy; fastcgi_temp_path /tmp/fastcgi; uwsgi_temp_path /tmp/uwsgi; scgi_temp_path /tmp/scgi;' \
  nginx.conf
sed -i 's/listen 80;/listen 8080;/' conf.d/ragflow.conf
