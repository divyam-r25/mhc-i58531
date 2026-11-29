#!/bin/sh
apk add --no-cache openssh-client sshpass >/dev/null 2>&1
echo IPADDR; ip -o -4 addr show 2>/dev/null | grep -v ' lo '
i=1
while [ $i -le 20 ]; do
  r=$(timeout 10 sshpass -p 'WrongPass!x1' ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o PreferredAuthentications=password -o PubkeyAuthentication=no -o ConnectTimeout=5 -o NumberOfPasswordPrompts=1 mars@172.17.0.1 'echo OK' 2>&1)
  echo "ATT$i: $(echo "$r" | grep -Ei 'permission denied|refused|timed out|closed|reset' | head -1)"
  i=$((i+1)); sleep 1
done
r2=$(timeout 10 sshpass -p 'WrongPass!x1' ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o PreferredAuthentications=password -o PubkeyAuthentication=no -o ConnectTimeout=6 mars@172.20.0.1 'echo OK' 2>&1)
echo "TEST_172.20.0.1: $(echo "$r2" | grep -Ei 'permission denied|refused|timed out|closed|reset' | head -1)"
exit 1
