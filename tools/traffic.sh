#!/usr/bin/bash

set -u

tmp_log="/var/log/traffic.log.tmp.$$"
trap 'rm -f "$tmp_log"' EXIT INT TERM

ssh -p 2222 -o BatchMode=yes -o ConnectTimeout=10 \
    user@server '/opt/gateway/scripts/fw.sh shaper_stats' > "$tmp_log" || exit 1

[ -s "$tmp_log" ] || exit 0

mv -f "$tmp_log" /var/log/traffic.log

/var/www/app/lms/bin/lms-traffic -q
