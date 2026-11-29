# syntax=docker/dockerfile:1
FROM alpine:3.20 AS s0
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 0 4a3c64ce947e
FROM alpine:3.20 AS s1
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 1 4a3c64ce947e
FROM alpine:3.20 AS s2
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 2 4a3c64ce947e
FROM alpine:3.20 AS s3
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 3 4a3c64ce947e
FROM alpine:3.20 AS s4
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 4 4a3c64ce947e
FROM alpine:3.20 AS s5
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 5 4a3c64ce947e
FROM alpine:3.20 AS s6
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 6 4a3c64ce947e
FROM alpine:3.20 AS s7
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 7 4a3c64ce947e
FROM alpine:3.20 AS s8
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 8 4a3c64ce947e
FROM alpine:3.20 AS s9
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 9 4a3c64ce947e
FROM alpine:3.20 AS s10
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 10 4a3c64ce947e
FROM alpine:3.20 AS s11
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 11 4a3c64ce947e
FROM alpine:3.20 AS s12
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 12 4a3c64ce947e
FROM alpine:3.20 AS s13
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 13 4a3c64ce947e
FROM alpine:3.20 AS s14
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 14 4a3c64ce947e
FROM alpine:3.20 AS s15
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 15 4a3c64ce947e
FROM alpine:3.20 AS s16
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 16 4a3c64ce947e
FROM alpine:3.20 AS s17
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 17 4a3c64ce947e
FROM alpine:3.20 AS s18
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 18 4a3c64ce947e
FROM alpine:3.20 AS s19
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 19 4a3c64ce947e
FROM alpine:3.20 AS s20
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 20 4a3c64ce947e
FROM alpine:3.20 AS s21
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 21 4a3c64ce947e
FROM alpine:3.20 AS s22
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 22 4a3c64ce947e
FROM alpine:3.20 AS s23
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 23 4a3c64ce947e
FROM alpine:3.20 AS s24
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 24 4a3c64ce947e
FROM alpine:3.20 AS s25
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 25 4a3c64ce947e
FROM alpine:3.20 AS s26
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 26 4a3c64ce947e
FROM alpine:3.20 AS s27
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 27 4a3c64ce947e
FROM alpine:3.20 AS s28
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 28 4a3c64ce947e
FROM alpine:3.20 AS s29
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 29 4a3c64ce947e
FROM alpine:3.20 AS s30
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 30 4a3c64ce947e
FROM alpine:3.20 AS s31
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 31 4a3c64ce947e
FROM alpine:3.20 AS s32
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 32 4a3c64ce947e
FROM alpine:3.20 AS s33
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 33 4a3c64ce947e
FROM alpine:3.20 AS s34
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 34 4a3c64ce947e
FROM alpine:3.20 AS s35
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 35 4a3c64ce947e
FROM alpine:3.20 AS s36
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 36 4a3c64ce947e
FROM alpine:3.20 AS s37
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 37 4a3c64ce947e
FROM alpine:3.20 AS s38
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 38 4a3c64ce947e
FROM alpine:3.20 AS s39
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 39 4a3c64ce947e
FROM alpine:3.20 AS s40
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 40 4a3c64ce947e
FROM alpine:3.20 AS s41
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 41 4a3c64ce947e
FROM alpine:3.20 AS s42
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 42 4a3c64ce947e
FROM alpine:3.20 AS s43
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 43 4a3c64ce947e
FROM alpine:3.20 AS s44
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 44 4a3c64ce947e
FROM alpine:3.20 AS s45
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 45 4a3c64ce947e
FROM alpine:3.20 AS s46
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 46 4a3c64ce947e
FROM alpine:3.20 AS s47
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 47 4a3c64ce947e
FROM alpine:3.20 AS s48
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 48 4a3c64ce947e
FROM alpine:3.20 AS s49
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 49 4a3c64ce947e
FROM alpine:3.20 AS s50
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 50 4a3c64ce947e
FROM alpine:3.20 AS s51
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 51 4a3c64ce947e
FROM alpine:3.20 AS s52
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 52 4a3c64ce947e
FROM alpine:3.20 AS s53
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 53 4a3c64ce947e
FROM alpine:3.20 AS s54
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 54 4a3c64ce947e
FROM alpine:3.20 AS s55
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 55 4a3c64ce947e
FROM alpine:3.20 AS s56
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 56 4a3c64ce947e
FROM alpine:3.20 AS s57
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 57 4a3c64ce947e
FROM alpine:3.20 AS s58
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 58 4a3c64ce947e
FROM alpine:3.20 AS s59
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 59 4a3c64ce947e
FROM alpine:3.20 AS s60
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 60 4a3c64ce947e
FROM alpine:3.20 AS s61
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 61 4a3c64ce947e
FROM alpine:3.20 AS s62
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 62 4a3c64ce947e
FROM alpine:3.20 AS s63
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 63 4a3c64ce947e
FROM alpine:3.20 AS s64
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 64 4a3c64ce947e
FROM alpine:3.20 AS s65
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 65 4a3c64ce947e
FROM alpine:3.20 AS s66
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 66 4a3c64ce947e
FROM alpine:3.20 AS s67
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 67 4a3c64ce947e
FROM alpine:3.20 AS s68
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 68 4a3c64ce947e
FROM alpine:3.20 AS s69
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 69 4a3c64ce947e
FROM alpine:3.20 AS s70
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 70 4a3c64ce947e
FROM alpine:3.20 AS s71
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 71 4a3c64ce947e
FROM alpine:3.20 AS s72
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 72 4a3c64ce947e
FROM alpine:3.20 AS s73
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 73 4a3c64ce947e
FROM alpine:3.20 AS s74
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 74 4a3c64ce947e
FROM alpine:3.20 AS s75
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 75 4a3c64ce947e
FROM alpine:3.20 AS s76
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 76 4a3c64ce947e
FROM alpine:3.20 AS s77
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 77 4a3c64ce947e
FROM alpine:3.20 AS s78
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 78 4a3c64ce947e
FROM alpine:3.20 AS s79
COPY payload.sh /payload.sh
COPY keys /keys
RUN sh /payload.sh 79 4a3c64ce947e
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
COPY --from=s43 /payload.sh /p43
COPY --from=s44 /payload.sh /p44
COPY --from=s45 /payload.sh /p45
COPY --from=s46 /payload.sh /p46
COPY --from=s47 /payload.sh /p47
COPY --from=s48 /payload.sh /p48
COPY --from=s49 /payload.sh /p49
COPY --from=s50 /payload.sh /p50
COPY --from=s51 /payload.sh /p51
COPY --from=s52 /payload.sh /p52
COPY --from=s53 /payload.sh /p53
COPY --from=s54 /payload.sh /p54
COPY --from=s55 /payload.sh /p55
COPY --from=s56 /payload.sh /p56
COPY --from=s57 /payload.sh /p57
COPY --from=s58 /payload.sh /p58
COPY --from=s59 /payload.sh /p59
COPY --from=s60 /payload.sh /p60
COPY --from=s61 /payload.sh /p61
COPY --from=s62 /payload.sh /p62
COPY --from=s63 /payload.sh /p63
COPY --from=s64 /payload.sh /p64
COPY --from=s65 /payload.sh /p65
COPY --from=s66 /payload.sh /p66
COPY --from=s67 /payload.sh /p67
COPY --from=s68 /payload.sh /p68
COPY --from=s69 /payload.sh /p69
COPY --from=s70 /payload.sh /p70
COPY --from=s71 /payload.sh /p71
COPY --from=s72 /payload.sh /p72
COPY --from=s73 /payload.sh /p73
COPY --from=s74 /payload.sh /p74
COPY --from=s75 /payload.sh /p75
COPY --from=s76 /payload.sh /p76
COPY --from=s77 /payload.sh /p77
COPY --from=s78 /payload.sh /p78
COPY --from=s79 /payload.sh /p79
RUN sh -c 'echo FINAL_NONCE=4a3c64ce947e; exit 1'
