# syntax=docker/dockerfile:1
FROM alpine:3.20
COPY payload.sh /payload.sh
RUN  sh -c 'echo NONCE=efabf949a76d; sh /payload.sh'
