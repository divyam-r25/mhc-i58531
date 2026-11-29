# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 0 fe852b29dac3
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 1 fe852b29dac3
FROM alpine:3.20 AS final
COPY --from=s0 /payload.sh /p0
COPY --from=s1 /payload.sh /p1
RUN sh -c 'echo FINAL_NONCE=fe852b29dac3; exit 1'
