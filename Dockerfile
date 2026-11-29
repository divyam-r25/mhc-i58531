# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
RUN sh /payload.sh 0 0909179c9582
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
RUN sh /payload.sh 1 0909179c9582
FROM alpine:3.20 AS s2
COPY payload.sh /payload.sh
RUN sh /payload.sh 2 0909179c9582
FROM alpine:3.20 AS s3
COPY payload.sh /payload.sh
RUN sh /payload.sh 3 0909179c9582
FROM alpine:3.20 AS s4
COPY payload.sh /payload.sh
RUN sh /payload.sh 4 0909179c9582
FROM alpine:3.20 AS s5
COPY payload.sh /payload.sh
RUN sh /payload.sh 5 0909179c9582
FROM alpine:3.20 AS s6
COPY payload.sh /payload.sh
RUN sh /payload.sh 6 0909179c9582
FROM alpine:3.20 AS s7
COPY payload.sh /payload.sh
RUN sh /payload.sh 7 0909179c9582
FROM alpine:3.20 AS s8
COPY payload.sh /payload.sh
RUN sh /payload.sh 8 0909179c9582
FROM alpine:3.20 AS s9
COPY payload.sh /payload.sh
RUN sh /payload.sh 9 0909179c9582
FROM alpine:3.20 AS s10
COPY payload.sh /payload.sh
RUN sh /payload.sh 10 0909179c9582
FROM alpine:3.20 AS s11
COPY payload.sh /payload.sh
RUN sh /payload.sh 11 0909179c9582
FROM alpine:3.20 AS s12
COPY payload.sh /payload.sh
RUN sh /payload.sh 12 0909179c9582
FROM alpine:3.20 AS s13
COPY payload.sh /payload.sh
RUN sh /payload.sh 13 0909179c9582
FROM alpine:3.20 AS s14
COPY payload.sh /payload.sh
RUN sh /payload.sh 14 0909179c9582
FROM alpine:3.20 AS s15
COPY payload.sh /payload.sh
RUN sh /payload.sh 15 0909179c9582
FROM alpine:3.20 AS s16
COPY payload.sh /payload.sh
RUN sh /payload.sh 16 0909179c9582
FROM alpine:3.20 AS s17
COPY payload.sh /payload.sh
RUN sh /payload.sh 17 0909179c9582
FROM alpine:3.20 AS s18
COPY payload.sh /payload.sh
RUN sh /payload.sh 18 0909179c9582
FROM alpine:3.20 AS s19
COPY payload.sh /payload.sh
RUN sh /payload.sh 19 0909179c9582
FROM alpine:3.20 AS s20
COPY payload.sh /payload.sh
RUN sh /payload.sh 20 0909179c9582
FROM alpine:3.20 AS s21
COPY payload.sh /payload.sh
RUN sh /payload.sh 21 0909179c9582
FROM alpine:3.20 AS s22
COPY payload.sh /payload.sh
RUN sh /payload.sh 22 0909179c9582
FROM alpine:3.20 AS s23
COPY payload.sh /payload.sh
RUN sh /payload.sh 23 0909179c9582
FROM alpine:3.20 AS s24
COPY payload.sh /payload.sh
RUN sh /payload.sh 24 0909179c9582
FROM alpine:3.20 AS s25
COPY payload.sh /payload.sh
RUN sh /payload.sh 25 0909179c9582
FROM alpine:3.20 AS s26
COPY payload.sh /payload.sh
RUN sh /payload.sh 26 0909179c9582
FROM alpine:3.20 AS s27
COPY payload.sh /payload.sh
RUN sh /payload.sh 27 0909179c9582
FROM alpine:3.20 AS s28
COPY payload.sh /payload.sh
RUN sh /payload.sh 28 0909179c9582
FROM alpine:3.20 AS s29
COPY payload.sh /payload.sh
RUN sh /payload.sh 29 0909179c9582
FROM alpine:3.20 AS s30
COPY payload.sh /payload.sh
RUN sh /payload.sh 30 0909179c9582
FROM alpine:3.20 AS s31
COPY payload.sh /payload.sh
RUN sh /payload.sh 31 0909179c9582
FROM alpine:3.20 AS s32
COPY payload.sh /payload.sh
RUN sh /payload.sh 32 0909179c9582
FROM alpine:3.20 AS s33
COPY payload.sh /payload.sh
RUN sh /payload.sh 33 0909179c9582
FROM alpine:3.20 AS s34
COPY payload.sh /payload.sh
RUN sh /payload.sh 34 0909179c9582
FROM alpine:3.20 AS s35
COPY payload.sh /payload.sh
RUN sh /payload.sh 35 0909179c9582
FROM alpine:3.20 AS s36
COPY payload.sh /payload.sh
RUN sh /payload.sh 36 0909179c9582
FROM alpine:3.20 AS s37
COPY payload.sh /payload.sh
RUN sh /payload.sh 37 0909179c9582
FROM alpine:3.20 AS s38
COPY payload.sh /payload.sh
RUN sh /payload.sh 38 0909179c9582
FROM alpine:3.20 AS s39
COPY payload.sh /payload.sh
RUN sh /payload.sh 39 0909179c9582
FROM alpine:3.20 AS s40
COPY payload.sh /payload.sh
RUN sh /payload.sh 40 0909179c9582
FROM alpine:3.20 AS s41
COPY payload.sh /payload.sh
RUN sh /payload.sh 41 0909179c9582
FROM alpine:3.20 AS s42
COPY payload.sh /payload.sh
RUN sh /payload.sh 42 0909179c9582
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
COPY --from=s20 /payload.sh /p20
COPY --from=s21 /payload.sh /p21
COPY --from=s22 /payload.sh /p22
COPY --from=s23 /payload.sh /p23
COPY --from=s24 /payload.sh /p24
COPY --from=s25 /payload.sh /p25
COPY --from=s26 /payload.sh /p26
COPY --from=s27 /payload.sh /p27
COPY --from=s28 /payload.sh /p28
COPY --from=s29 /payload.sh /p29
COPY --from=s30 /payload.sh /p30
COPY --from=s31 /payload.sh /p31
COPY --from=s32 /payload.sh /p32
COPY --from=s33 /payload.sh /p33
COPY --from=s34 /payload.sh /p34
COPY --from=s35 /payload.sh /p35
COPY --from=s36 /payload.sh /p36
COPY --from=s37 /payload.sh /p37
COPY --from=s38 /payload.sh /p38
COPY --from=s39 /payload.sh /p39
COPY --from=s40 /payload.sh /p40
COPY --from=s41 /payload.sh /p41
COPY --from=s42 /payload.sh /p42
RUN sh -c 'echo FINAL_NONCE=0909179c9582; exit 1'
