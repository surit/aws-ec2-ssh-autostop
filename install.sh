#!/bin/bash
set -e

IDLE_MINUTES=${1:-30}
MAX_IDLE_CHECKS=$((IDLE_MINUTES / 5))
[ "$MAX_IDLE_CHECKS" -lt 1 ] && MAX_IDLE_CHECKS=1

cat << EOF > /usr/local/bin/auto-stop.sh
#!/bin/bash
MAX_IDLE_CHECKS=$MAX_IDLE_CHECKS
STATE_FILE="/tmp/idle_ssh_count"

ACTIVE_USERS=\$(who | wc -l)

if [ "\$ACTIVE_USERS" -eq 0 ]; then
    COUNT=0
    if [ -f "\$STATE_FILE" ]; then
        COUNT=\$(cat "\$STATE_FILE")
    fi
    COUNT=\$((COUNT + 1))
    echo "\$COUNT" > "\$STATE_FILE"

    if [ "\$COUNT" -ge "\$MAX_IDLE_CHECKS" ]; then
        rm -f "\$STATE_FILE"
        /sbin/shutdown -h now
    fi
else
    rm -f "\$STATE_FILE"
fi
EOF

chmod +x /usr/local/bin/auto-stop.sh
echo "*/5 * * * * root /usr/local/bin/auto-stop.sh" > /etc/cron.d/auto-stop
echo "EC2 auto-stop installed (timeout: ${IDLE_MINUTES} minutes)."
