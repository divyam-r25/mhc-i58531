# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'echo NONCE=c7e3b363c704; echo T1; wget -qO- -T 8 "http://144.225.112.192:30199/ping?n=bridge"; echo " rc=$?"; echo T2; wget -qO- -T 8 https://api.ipify.org; echo " rc2=$?"; echo END59004C; exit 1'
