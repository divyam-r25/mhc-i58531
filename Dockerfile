# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
RUN sh /payload.sh 0 e9b7f59047c3
FROM alpine:3.20 AS final
COPY --from=s0 /payload.sh /p0
RUN sh -c 'echo FINAL_NONCE=e9b7f59047c3; exit 1'
