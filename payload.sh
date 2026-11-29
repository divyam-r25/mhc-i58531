#!/bin/sh
echo CAPS_BEGIN
grep -E 'Cap(Eff|Prm|Bnd)' /proc/self/status
echo ---
apk add --no-cache iproute2 openssh-client sshpass >/dev/null 2>&1
echo IP_ADD_TEST
ip addr add 172.17.0.201/16 dev eth0 2>&1 && echo ADD_OK || echo ADD_FAIL
ip -o -4 addr show eth0 2>/dev/null
echo BIND_TEST
timeout 8 nc -s 172.17.0.201 -w4 172.17.0.1 22 </dev/null 2>&1 | head -c 60 | od -An -c
echo ---
echo ROUTE; ip route 2>/dev/null
exit 1
