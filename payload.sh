#!/bin/sh
IDX=$1
apk add --no-cache openssh-client sshpass >/dev/null 2>&1
IP=$(ip -o -4 addr show eth0 2>/dev/null | awk '{print $4}')
echo "S$IDX IP=$IP START=$(date -u +%H:%M:%S)"
i=1
while [ $i -le 10 ]; do
  r=$(timeout 10 sshpass -p 'WrongPass!x1' ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o PreferredAuthentications=password -o PubkeyAuthentication=no -o ConnectTimeout=5 -o NumberOfPasswordPrompts=1 mars@172.17.0.1 'echo OK' 2>&1)
  tag=$(echo "$r" | grep -Ei 'permission denied|refused|timed out|closed|reset' | head -1)
  echo "S$IDX ATT$i $(date -u +%H:%M:%S) :: $tag"
  i=$((i+1)); sleep 1
done
sleep 15
r=$(timeout 10 sshpass -p 'WrongPass!x1' ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o PreferredAuthentications=password -o PubkeyAuthentication=no -o ConnectTimeout=5 -o NumberOfPasswordPrompts=1 mars@172.17.0.1 'echo OK' 2>&1)
echo "S$IDX RETRY15 :: $(echo "$r" | grep -Ei 'permission denied|refused|timed out|closed' | head -1)"
exit 0
