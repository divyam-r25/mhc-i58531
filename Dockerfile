# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY payload.sh /payload.sh
RUN  sh -c 'echo NONCE=28d58d845a9e; sh /payload.sh'
