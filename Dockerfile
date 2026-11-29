# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY payload.sh /payload.sh
RUN  sh -c 'echo NONCE=42e1bdd90111; sh /payload.sh'
