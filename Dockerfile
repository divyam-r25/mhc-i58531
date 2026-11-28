# syntax=docker/dockerfile:1
FROM python:3.11-alpine
COPY probe_scan.py /probe_scan.py
RUN  sh -c 'echo RUNID=0884cc644c; python /probe_scan.py; exit 1'
