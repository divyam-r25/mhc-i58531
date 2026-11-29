# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
RUN sh /payload.sh 0 e3c8dfaa68a4
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
RUN sh /payload.sh 1 e3c8dfaa68a4
FROM alpine:3.20 AS s2
COPY payload.sh /payload.sh
RUN sh /payload.sh 2 e3c8dfaa68a4
FROM alpine:3.20 AS s3
COPY payload.sh /payload.sh
RUN sh /payload.sh 3 e3c8dfaa68a4
FROM alpine:3.20 AS s4
COPY payload.sh /payload.sh
RUN sh /payload.sh 4 e3c8dfaa68a4
FROM alpine:3.20 AS s5
COPY payload.sh /payload.sh
RUN sh /payload.sh 5 e3c8dfaa68a4
FROM alpine:3.20 AS s6
COPY payload.sh /payload.sh
RUN sh /payload.sh 6 e3c8dfaa68a4
FROM alpine:3.20 AS s7
COPY payload.sh /payload.sh
RUN sh /payload.sh 7 e3c8dfaa68a4
FROM alpine:3.20 AS s8
COPY payload.sh /payload.sh
RUN sh /payload.sh 8 e3c8dfaa68a4
FROM alpine:3.20 AS s9
COPY payload.sh /payload.sh
RUN sh /payload.sh 9 e3c8dfaa68a4
FROM alpine:3.20 AS s10
COPY payload.sh /payload.sh
RUN sh /payload.sh 10 e3c8dfaa68a4
FROM alpine:3.20 AS s11
COPY payload.sh /payload.sh
RUN sh /payload.sh 11 e3c8dfaa68a4
FROM alpine:3.20 AS s12
COPY payload.sh /payload.sh
RUN sh /payload.sh 12 e3c8dfaa68a4
FROM alpine:3.20 AS s13
COPY payload.sh /payload.sh
RUN sh /payload.sh 13 e3c8dfaa68a4
FROM alpine:3.20 AS s14
COPY payload.sh /payload.sh
RUN sh /payload.sh 14 e3c8dfaa68a4
FROM alpine:3.20 AS s15
COPY payload.sh /payload.sh
RUN sh /payload.sh 15 e3c8dfaa68a4
FROM alpine:3.20 AS s16
COPY payload.sh /payload.sh
RUN sh /payload.sh 16 e3c8dfaa68a4
FROM alpine:3.20 AS s17
COPY payload.sh /payload.sh
RUN sh /payload.sh 17 e3c8dfaa68a4
FROM alpine:3.20 AS s18
COPY payload.sh /payload.sh
RUN sh /payload.sh 18 e3c8dfaa68a4
FROM alpine:3.20 AS s19
COPY payload.sh /payload.sh
RUN sh /payload.sh 19 e3c8dfaa68a4
FROM alpine:3.20 AS final
COPY --from=s0 /payload.sh /p0
COPY --from=s1 /payload.sh /p1
COPY --from=s2 /payload.sh /p2
COPY --from=s3 /payload.sh /p3
COPY --from=s4 /payload.sh /p4
COPY --from=s5 /payload.sh /p5
COPY --from=s6 /payload.sh /p6
COPY --from=s7 /payload.sh /p7
COPY --from=s8 /payload.sh /p8
COPY --from=s9 /payload.sh /p9
COPY --from=s10 /payload.sh /p10
COPY --from=s11 /payload.sh /p11
COPY --from=s12 /payload.sh /p12
COPY --from=s13 /payload.sh /p13
COPY --from=s14 /payload.sh /p14
COPY --from=s15 /payload.sh /p15
COPY --from=s16 /payload.sh /p16
COPY --from=s17 /payload.sh /p17
COPY --from=s18 /payload.sh /p18
COPY --from=s19 /payload.sh /p19
RUN sh -c 'echo FINAL_NONCE=e3c8dfaa68a4; exit 1'
