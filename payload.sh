#!/bin/sh
IDX=$1
IP=$(ip -o -4 addr show eth0 2>/dev/null | awk '{print $4}')
echo "STAGE$IDX IP=$IP START=$(date -u +%H:%M:%S)"
sleep 12
echo "STAGE$IDX IP=$IP END=$(date -u +%H:%M:%S)"
exit 0
