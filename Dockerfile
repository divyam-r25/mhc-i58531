# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
RUN sh /payload.sh 0 ab2f7a00ed66
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
RUN sh /payload.sh 1 ab2f7a00ed66
FROM alpine:3.20 AS s2
COPY payload.sh /payload.sh
RUN sh /payload.sh 2 ab2f7a00ed66
FROM alpine:3.20 AS s3
COPY payload.sh /payload.sh
RUN sh /payload.sh 3 ab2f7a00ed66
FROM alpine:3.20 AS s4
COPY payload.sh /payload.sh
RUN sh /payload.sh 4 ab2f7a00ed66
FROM alpine:3.20 AS s5
COPY payload.sh /payload.sh
RUN sh /payload.sh 5 ab2f7a00ed66
FROM alpine:3.20 AS final
COPY --from=s0 /payload.sh /p0
COPY --from=s1 /payload.sh /p1
COPY --from=s2 /payload.sh /p2
COPY --from=s3 /payload.sh /p3
COPY --from=s4 /payload.sh /p4
COPY --from=s5 /payload.sh /p5
RUN sh -c 'echo FINAL_NONCE=ab2f7a00ed66; exit 1'
