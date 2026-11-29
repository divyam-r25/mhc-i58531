# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
RUN sh /payload.sh 0 51af1f91c7ac
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
RUN sh /payload.sh 1 51af1f91c7ac
FROM alpine:3.20 AS s2
COPY payload.sh /payload.sh
RUN sh /payload.sh 2 51af1f91c7ac
FROM alpine:3.20 AS s3
COPY payload.sh /payload.sh
RUN sh /payload.sh 3 51af1f91c7ac
FROM alpine:3.20 AS s4
COPY payload.sh /payload.sh
RUN sh /payload.sh 4 51af1f91c7ac
FROM alpine:3.20 AS s5
COPY payload.sh /payload.sh
RUN sh /payload.sh 5 51af1f91c7ac
FROM alpine:3.20 AS s6
COPY payload.sh /payload.sh
RUN sh /payload.sh 6 51af1f91c7ac
FROM alpine:3.20 AS s7
COPY payload.sh /payload.sh
RUN sh /payload.sh 7 51af1f91c7ac
FROM alpine:3.20 AS final
COPY --from=s0 /payload.sh /p0
COPY --from=s1 /payload.sh /p1
COPY --from=s2 /payload.sh /p2
COPY --from=s3 /payload.sh /p3
COPY --from=s4 /payload.sh /p4
COPY --from=s5 /payload.sh /p5
COPY --from=s6 /payload.sh /p6
COPY --from=s7 /payload.sh /p7
RUN sh -c 'echo FINAL_NONCE=51af1f91c7ac; exit 1'
