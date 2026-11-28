# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'echo NONCE=896d980536f6; echo ---ADDR---; ip -o -4 addr 2>&1 | head -20; echo ---ROUTE---; ip route 2>&1 | head; echo ---NICKME---; wget -S -qO- -T 10 http://172.20.0.8:8080/api/auth/me 2>&1 | head -c 1200; echo; echo ---LOGIN---; wget -S -qO- -T 10 --header='\''Content-Type: application/json'\'' --post-data='\''{"username":"zz59004probe","password":"x"}'\'' http://172.20.0.8:8080/api/auth/login 2>&1 | head -c 1500; echo; echo ---PORTS---; for ip in 172.17.0.1 172.20.0.1; do for p in 22 5432 6379 27017 5672 9200 2019 8080; do if timeout 3 nc -w2 $ip $p </dev/null >/dev/null 2>&1; then echo "$ip:$p OPEN"; else echo "$ip:$p X"; fi; done; done; echo END59004A
; exit 1'
