# syntax=docker/dockerfile:1
FROM python:3.11-alpine
COPY probe_mongo.py /probe_mongo.py
RUN  sh -c 'echo RUNID=ffd42c0c63; pip install --no-cache-dir pymongo==4.6.3 2>&1 | tail -2'
RUN  sh -c 'echo RUNID=5b5c25f923; python /probe_mongo.py; exit 1'
