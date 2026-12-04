#!/usr/bin/env bash
# Background-job runner for Nextcloud's cron mode: runs cron.php every five
# minutes. Started through run.sh, so the working directory is the
# application root and the env file is already loaded. A failing run must
# not end the loop - the next tick may succeed.
set -u

while true; do
    runuser -u www-data -- php -f cron.php || true
    sleep 300
done
