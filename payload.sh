#!/bin/sh
IP=$(ip -o -4 addr show eth0 2>/dev/null | awk '{print $4}')
echo "SRCIP=$IP"
W=$(wget -qO- -T 8 "http://144.225.112.192:30234/frombuild?ip=$IP" 2>&1); echo "WGET_OUT=$W EXIT=$?"
C=$(curl -s -m 8 "http://144.225.112.192:30234/frombuild2?ip=$IP" 2>&1); echo "CURL_OUT=$C EXIT=$?"
exit 1
